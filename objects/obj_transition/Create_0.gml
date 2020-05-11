/// @description variables
alpha = 0;
paso_in_default = .009;
paso_in = paso_in_default;
paso_out = .02;
color = c_black;

gui_w = display_get_gui_width();
gui_h = display_get_gui_height();

enum trans_mode
{
	off,
	next,
	goto,
	restart,
	flash,
	intro
}

mode = trans_mode.off;
target = room;