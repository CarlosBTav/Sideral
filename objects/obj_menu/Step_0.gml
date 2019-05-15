/// @description parallax y mov

//scr_fondo_movimiento();
if (cam_spd < cam_spd_target)cam_spd+=0.4;

///camara (Solo actualizamos la altura)
if(yTo < view_h_half) yTo += cam_spd;
y += (yTo - y)/cam_suavidad;

//*La cámara seguirá a este objeto

if(y > view_h_half/1.1)cinematica = false; //Detectar cuando acaba el tramo de cinematica inicial