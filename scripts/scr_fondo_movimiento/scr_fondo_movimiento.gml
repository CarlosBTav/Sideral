/// @description scr_fondo_movimiento
movx_bg +=3;
movy_bg +=1;

var xx = x + movx_bg;
var yy = y + movy_bg;

__background_set( e__BG.X, 0, xx*.8);
__background_set( e__BG.Y, 0, yy*.8);

__background_set( e__BG.X, 1, xx*.65);
__background_set( e__BG.Y, 1, yy*.65);

__background_set( e__BG.X, 2, xx*.25);
__background_set( e__BG.Y, 2, yy*.25);
