draw_clear(DEMO_BACK);
if (scene != undefined) scene.draw(pad);
draw_rectangle_color(0, 0, DEMO_W, 44, DEMO_BACK, DEMO_BACK, DEMO_BACK, DEMO_BACK, false);
for (var _i = 0; _i < 5; _i++)
{
    var _w = DEMO_W / 5, _x = _i * _w;
    draw_set_color(_i == page ? #2f6f8f : #26313d);
    draw_rectangle(_x + 2, 4, _x + _w - 3, 40, false);
    demo_text(_x + 14, 13, names[_i], c_white);
}
if (page == 4)
{
    var _t = global.gt_state, _n = array_length(_t.lines);
    demo_text(24, 56, $"{_t.passed} passed, {_t.failed} failed{_t.done ? "" : ", testing " + _t.part}", _t.failed == 0 ? DEMO_GOOD : #e07a5f, 1.4);
    for (var _i = max(0, _n - 28); _i < _n; _i++) demo_text(24, 96 + (_i - max(0, _n - 28)) * 22, _t.lines[_i]);
}
else if (page != 1) for (var _i = 0; _i < array_length(news); _i++) demo_text(24, 694 - _i * 20, news[_i], merge_color(DEMO_SOFT, DEMO_BACK, _i * 0.2));
