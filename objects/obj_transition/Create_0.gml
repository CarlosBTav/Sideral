/// @description variables
alpha = 1;
paso_in = .009;
paso_out = .02;

gui_w = display_get_gui_width();
gui_h = display_get_gui_height();

enum trans_mode
{
	off,
	next,
	goto,
	restart,
	intro
}

mode = trans_mode.intro;
target = room;