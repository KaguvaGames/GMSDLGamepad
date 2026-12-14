/* GMSDLGamepad for HTML5: the C++ of the native platforms compiled to WebAssembly, plus this glue.
 * Made by tools/web/make_web.py: edit tools/web/bridge.js or the C++ sources, not GMSDLGamepad.js.
 *
 * The browser finds the controllers (navigator.getGamepads) and shakes them (vibrationActuator). Everything else is done by the
 * same code as on the other platforms: before every sdl_gamepad_update() the state of the browser's controllers is copied
 * into the module's memory (WebPad in src/core/sgp_platform.cpp).
 *
 * GameMaker's functions pass numbers, strings, and ArrayBuffers (buffer_get_address). Numbers go straight in. Arguments
 * packed by extgen are copied into WebAssembly's memory, results out of it.
 *
 * Contains the controller part of SDL 3, Copyright (C) 1997-2026 Sam Lantinga, zlib License (the full text is in the
 * extension's LICENSE).
 */
var GMSDLGamepad_wasm = (function () {
    'use strict';
    var RET = 1024; // bytes copied back for a returned struct: more than the largest one
    var E = null, u8 = null, dv = null, error = '';
    var events = 0, eventsSize = 0;
    var args = 0, argsSize = 0, ret = 0, texts = [];
    var pool = [], queued = 0; // [address, capacity, ArrayBuffer, size] for each buffer of the coming call
    var enc = new TextEncoder(), dec = new TextDecoder('utf-8');

    function mem() {
        if (u8 === null || u8.buffer !== E.memory.buffer) { u8 = new Uint8Array(E.memory.buffer); dv = new DataView(E.memory.buffer); }
        return u8;
    }
    function string(p) {
        var m = mem(), e = p;
        while (m[e] !== 0) e++;
        return e === p ? '' : dec.decode(m.subarray(p, e));
    }
    // What the module needs from JavaScript
    function runtime(memory, hooks) {
        var dec = new TextDecoder('utf-8');
        function clock() { return typeof performance !== 'undefined' ? performance.now() : Date.now(); }
        var known = {
            emscripten_get_now: clock,
            clock_time_get: function (id, precision, out) { new DataView(memory()).setBigUint64(out, BigInt(Math.round(clock() * 1e6)), true); return 0; },
            fd_write: function (fd, iov, n, out) {
                var m = memory(), dv = new DataView(m), s = '', total = 0;
                for (var i = 0; i < n; i++) { var p = dv.getUint32(iov + i * 8, true), l = dv.getUint32(iov + i * 8 + 4, true); s += dec.decode(new Uint8Array(m, p, l)); total += l; }
                dv.setUint32(out, total, true); if (s.trim() !== '') console.log('GMSDLGamepad: ' + s); return 0;
            },
            proc_exit: function (c) { throw new Error('GMSDLGamepad: the WebAssembly module stopped with code ' + c); }
        };
        for (var k in hooks) known[k] = hooks[k];
        // Everything else the C library names (files, environment...) is never used: 52 is "not supported"
        return function (module) {
            var o = {};
            WebAssembly.Module.imports(module).forEach(function (i) {
                if (!o[i.module]) o[i.module] = {};
                if (i.kind === 'function') o[i.module][i.name] = known[i.name] || function () { return 52; };
            });
            return o;
        };
    }
    var imports = runtime(function () { return E.memory.buffer; }, {
        emscripten_notify_memory_growth: function () { u8 = null; }
    });
    function start(instance) {
        E = instance.exports;
        if (E._initialize) E._initialize();
        ret = E.malloc(8192);
    }
    // ---- controllers: 8 times WebPad, see src/core/sgp_platform.cpp
    var PADS = 8, SIZE = 372, BUTTON = 32, AXIS = 160, OUT = 224, NAME = 244, NAMES = 128;
    var slots = [], connections = 0;
    // "Wireless Controller (STANDARD GAMEPAD Vendor: 054c Product: 0ce6)" in Chrome, "054c-0ce6-Wireless Controller" in Firefox
    function identity(id) {
        var m = /Vendor:\s*([0-9a-f]{4}).*Product:\s*([0-9a-f]{4})/i.exec(id), name = id;
        if (m) name = id.replace(/\s*\((STANDARD GAMEPAD\s*)?Vendor:.*$/i, '');
        else if ((m = /^([0-9a-f]{1,4})-([0-9a-f]{1,4})-(.*)$/i.exec(id))) name = m[3];
        else name = id.replace(/\s*\((XInput )?STANDARD GAMEPAD\)\s*$/i, '');
        var vendor = m ? parseInt(m[1], 16) : 0, product = m ? parseInt(m[2], 16) : 0;
        if (!m && /xinput|xbox/i.test(id)) { vendor = 0x045e; product = 0x028e; } // Chrome gives XInput controllers no numbers
        return { name: name.trim() || 'Controller', vendor: vendor, product: product };
    }
    function shaker(p) {
        var v = p.vibrationActuator;
        if (v && typeof v.playEffect === 'function') return v;
        return null;
    }
    function canTriggers(v) { return !!v && !!v.effects && Array.prototype.indexOf.call(v.effects, 'trigger-rumble') >= 0; }
    function quiet(promise) { if (promise && typeof promise.catch === 'function') promise.catch(function () {}); }
    var SHAKE = 1000; // an order lasts this long and is given again while it goes on, so a page that stops leaves nothing shaking
    function shake(p, s, low, high, left, right, now) {
        var v = shaker(p), pulse = !v && p.hapticActuators && p.hapticActuators[0], on = low + high + left + right > 0;
        s.until = on ? now + SHAKE * 0.6 : 0;
        try {
            if (v) {
                if (!on) { if (typeof v.reset === 'function') quiet(v.reset()); else quiet(v.playEffect('dual-rumble', { duration: 1, strongMagnitude: 0, weakMagnitude: 0 })); }
                else if (left + right > 0 && canTriggers(v)) quiet(v.playEffect('trigger-rumble', { startDelay: 0, duration: SHAKE, strongMagnitude: low, weakMagnitude: high, leftTrigger: left, rightTrigger: right }));
                else quiet(v.playEffect('dual-rumble', { startDelay: 0, duration: SHAKE, strongMagnitude: low, weakMagnitude: high }));
            } else if (pulse) quiet(pulse.pulse(Math.max(low, high), on ? SHAKE : 1));
        } catch (e) { /* the controller is gone */ }
    }
    function controllers(update) {
        var list = [], base = E.gsg_web_pads(), i, k, n;
        // Not there on pages without https, and it throws in a frame that doesn't allow it
        try { if (typeof navigator !== 'undefined' && navigator.getGamepads) list = navigator.getGamepads() || []; } catch (e) { list = []; }
        mem();
        for (i = 0; i < PADS; i++) {
            var p = list[i], at = base + i * SIZE, s = slots[i];
            if (!p || !p.connected) { if (s) { dv.setInt32(at, 0, true); slots[i] = null; } continue; }
            if (!s || s.id !== p.id || s.buttons !== p.buttons.length || s.axes !== p.axes.length) {
                var who = identity(p.id), v = shaker(p), name = enc.encode(who.name).subarray(0, NAMES - 1);
                s = slots[i] = { id: p.id, buttons: p.buttons.length, axes: p.axes.length, rumbles: 0, until: 0 };
                connections = connections % 0x7ffffff0 + 1;
                [connections, p.mapping === 'standard' ? 1 : 0, who.vendor, who.product, v || (p.hapticActuators && p.hapticActuators.length) ? 1 : 0,
                    canTriggers(v) ? 1 : 0, Math.min(s.buttons, 32), Math.min(s.axes, 16)].forEach(function (x, j) { dv.setInt32(at + j * 4, x, true); });
                u8.fill(0, at + BUTTON, at + SIZE);
                u8.set(name, at + NAME);
            }
            for (k = 0, n = Math.min(s.buttons, 32); k < n; k++) {
                var b = p.buttons[k];
                dv.setFloat32(at + BUTTON + k * 4, typeof b === 'number' ? b : b.pressed && b.value < 0.5 && k !== 6 && k !== 7 ? 1 : b.value, true);
            }
            for (k = 0, n = Math.min(s.axes, 16); k < n; k++) dv.setFloat32(at + AXIS + k * 4, p.axes[k] || 0, true);
        }
        var result = update(), now = Date.now();
        mem();
        for (i = 0; i < PADS; i++) {
            s = slots[i];
            if (!s) continue;
            at = base + i * SIZE + OUT;
            var orders = dv.getInt32(at, true);
            if (orders !== s.rumbles || (s.until && now > s.until)) {
                s.rumbles = orders;
                shake(list[i], s, dv.getFloat32(at + 4, true), dv.getFloat32(at + 8, true), dv.getFloat32(at + 12, true), dv.getFloat32(at + 16, true), now);
            }
        }
        return result;
    }
    function stopShaking() {
        var list = [];
        try { list = navigator.getGamepads() || []; } catch (e) { /* none */ }
        for (var i = 0; i < PADS; i++) if (slots[i] && slots[i].until && list[i]) shake(list[i], slots[i], 0, 0, 0, 0, 0);
    }
    function bytes(b64) {
        var s = atob(b64), b = new Uint8Array(s.length);
        for (var i = 0; i < s.length; i++) b[i] = s.charCodeAt(i);
        return b;
    }
    // Raw deflate (RFC 1951). The browser's own DecompressionStream can't be waited for, and the game starts right away
    function inflate(src, size) {
        var out = new Uint8Array(size), o = 0, i = 0, hold = 0, have = 0;
        function bits(n) {
            while (have < n) { hold |= src[i++] << have; have += 8; }
            var v = hold & ((1 << n) - 1);
            hold >>>= n; have -= n;
            return v;
        }
        function tree(lengths) {
            var count = new Uint16Array(16), next = new Uint16Array(16), symbols = new Uint16Array(lengths.length), k;
            for (k = 0; k < lengths.length; k++) count[lengths[k]]++;
            count[0] = 0;
            for (k = 1; k < 16; k++) next[k] = next[k - 1] + count[k - 1];
            for (k = 0; k < lengths.length; k++) if (lengths[k]) symbols[next[lengths[k]]++] = k;
            return { count: count, symbols: symbols };
        }
        function symbol(t) {
            var code = 0, first = 0, index = 0;
            for (var n = 1; n < 16; n++) {
                if (have === 0) { hold = src[i++]; have = 8; }
                code |= hold & 1; hold >>>= 1; have--;
                var c = t.count[n];
                if (code - c < first) return t.symbols[index + code - first];
                index += c; first = (first + c) << 1; code <<= 1;
            }
            throw new Error('damaged data');
        }
        var lenBase = [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258];
        var lenBits = [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0];
        var order = [16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15];
        var last, type, lit, dist, k;
        do {
            last = bits(1); type = bits(2);
            if (type === 0) {
                hold = have = 0;
                var n = src[i] | src[i + 1] << 8; i += 4;
                out.set(src.subarray(i, i + n), o); o += n; i += n;
                continue;
            }
            if (type === 1) {
                var f = new Uint8Array(288);
                f.fill(8, 0, 144); f.fill(9, 144, 256); f.fill(7, 256, 280); f.fill(8, 280, 288);
                lit = tree(f); dist = tree(new Uint8Array(30).fill(5));
            } else {
                var nl = bits(5) + 257, nd = bits(5) + 1, nc = bits(4) + 4, cl = new Uint8Array(19), all = new Uint8Array(nl + nd);
                for (k = 0; k < nc; k++) cl[order[k]] = bits(3);
                var ct = tree(cl);
                for (k = 0; k < nl + nd;) {
                    var s = symbol(ct);
                    if (s < 16) all[k++] = s;
                    else { var v = s === 16 ? all[k - 1] : 0, r = s === 16 ? 3 + bits(2) : s === 17 ? 3 + bits(3) : 11 + bits(7); while (r--) all[k++] = v; }
                }
                lit = tree(all.subarray(0, nl)); dist = tree(all.subarray(nl));
            }
            for (;;) {
                var y = symbol(lit);
                if (y < 256) { out[o++] = y; continue; }
                if (y === 256) break;
                var len = lenBase[y - 257] + bits(lenBits[y - 257]), d = symbol(dist);
                var eb = d < 4 ? 0 : (d >> 1) - 1, back = d < 4 ? d + 1 : ((2 + (d & 1)) << eb) + 1 + bits(eb);
                while (len--) { out[o] = out[o - back]; o++; }
            }
        } while (!last);
        if (o !== size) throw new Error('damaged data');
        return out;
    }
    function failed(e) { error = String(e); console.error('GMSDLGamepad: WebAssembly did not start (' + error + '). It needs a browser of 2023 or later.'); }
    function load(b64, size) {
        if (typeof WebAssembly === 'undefined') { failed('no WebAssembly'); return; }
        var code;
        try { code = inflate(bytes(b64), size); } catch (e) { failed(e); return; }
        try {
            var m = new WebAssembly.Module(code);
            start(new WebAssembly.Instance(m, imports(m)));
        } catch (e) {
            // Some browsers refuse to compile on the main thread: sdl_gamepad_is_ready() turns true a moment later
            WebAssembly.compile(code).then(function (m) { return WebAssembly.instantiate(m, imports(m)).then(start); }).catch(failed);
        }
    }

    return {
        load: load,
        controllers: controllers,
        stopShaking: stopShaking,
        // GameMaker's numbers; an instance id or another reference is an object here: { type, value }
        num: function (v) { return typeof v === 'number' ? v : v !== null && typeof v === 'object' && typeof v.value === 'number' ? v.value : Number(v); },
        ready: function () { return E !== null; },
        exports: function () { return E; },
        queue: function (ab, size) {
            if (E === null) return 0;
            size = Math.min(size, ab.byteLength);
            var r = pool[queued];
            if (!r) r = pool[queued] = [0, 0, null, 0];
            if (r[1] < size || r[0] === 0) {
                if (r[0]) E.free(r[0]);
                r[1] = Math.max(size + (size >> 1), 4096);
                r[0] = E.malloc(r[1]);
            }
            r[2] = ab; r[3] = size;
            queued++;
            E.__EXT_NATIVE__GMSDLGamepad_queue_buffer(r[0], size);
            return 1;
        },
        // f(args, length[, result, length]): a packed call
        packed: function (f, ab, n, rab, rn) {
            if (argsSize < n || args === 0) { if (args) E.free(args); argsSize = Math.max(n * 2, 4096); args = E.malloc(argsSize); }
            mem().set(new Uint8Array(ab, 0, n), args);
            try {
                var v = rab ? f(args, n, ret, rn) : f(args, n);
                if (rab) this.result(rab, rn);
                return v;
            } finally {
                while (queued > 0) pool[--queued][2] = null;
            }
        },
        // the callbacks that wait: n bytes, or less than 0 when they need a larger buffer
        events: function (ab, size) {
            if (E === null) return 0;
            if (size > eventsSize) { if (events) E.free(events); eventsSize = size; events = E.malloc(size); }
            var n = E.__EXT_NATIVE__GMSDLGamepad_invocation_handler(events, size);
            if (n > 0) new Uint8Array(ab, 0, n).set(mem().subarray(events, events + n));
            return n;
        },
        ret: function () { return ret; },
        result: function (ab, n) { n = Math.min(n, RET, ab.byteLength); new Uint8Array(ab, 0, n).set(mem().subarray(ret, ret + n)); },
        string: string,
        // k: which argument it is. Each has memory of its own, so one call can take several texts
        text: function (s, k) {
            var b = enc.encode(s === undefined || s === null ? '' : String(s)), x = texts[k] || (texts[k] = { p: 0, size: 0 });
            if (x.size <= b.length) { if (x.p) E.free(x.p); x.size = b.length * 2 + 64; x.p = E.malloc(x.size); }
            var m = mem(); m.set(b, x.p); m[x.p + b.length] = 0;
            return x.p;
        }
    };
})();

