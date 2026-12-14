// Stands in for the browser's list of controllers in the autotest (gt_browser in scr_sgp_tests). Runs before the page.
(() => {
    const told = [0, 0, 0, 0, 0];
    let timer = 0;
    const stop = () => { clearTimeout(timer); told.fill(0); };
    const actuator = {
        effects: ['dual-rumble', 'trigger-rumble'],
        playEffect(type, p) {
            told[0] = p.strongMagnitude; told[1] = p.weakMagnitude;
            told[2] = type === 'trigger-rumble' ? p.leftTrigger : 0; told[3] = type === 'trigger-rumble' ? p.rightTrigger : 0;
            clearTimeout(timer); timer = setTimeout(stop, p.duration); // a browser forgets an order after its duration
            return Promise.resolve('complete');
        },
        reset() { stop(); return Promise.resolve('complete'); }
    };
    const button = v => ({ pressed: v > 0.3, touched: v > 0, value: v });
    const values = Array(18).fill(0); values[0] = 1; values[6] = 0.25; values[14] = 1; values[17] = 1;
    const fake = [
        { id: 'Wireless Controller (STANDARD GAMEPAD Vendor: 054c Product: 0df2)', index: 0, connected: true, mapping: 'standard', timestamp: 1, buttons: values.map(button), axes: [0.5, -1, 0, 0], vibrationActuator: actuator },
        null,
        { id: '1234-5678-Old Joystick', index: 2, connected: true, mapping: '', timestamp: 1, buttons: [0, 1, 0].map(button), axes: told }
    ];
    const none = fake.map(() => null);
    let now = none;
    navigator.getGamepads = () => now;
    window.fakePads = what => { now = what === 'all' ? fake : what === 'unplug' ? [null, null, fake[2]] : none; return what; };
})();
