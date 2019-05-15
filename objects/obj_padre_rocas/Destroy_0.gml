/// @description particles rotura
part_emitter_region(ps_roca_rotura,pe_roca_rotura,bbox_left, bbox_right,bbox_top, bbox_bottom,ps_shape_ellipse, ps_distr_gaussian);

//desintegracion
var explo = instance_create_layer(x,y,layer,obj_desintegrar);
if(object_get_name(object_index) = "obj_roca_grande"){
	part_emitter_burst(ps_roca_rotura,pe_roca_rotura,pt_roca_rotura,2.2*(image_xscale*6));
	explo.radio = 65*image_xscale;
	explo.col = make_color_rgb(51,22,50);
}
else{
	part_emitter_burst(ps_roca_rotura,pe_roca_rotura,pt_roca_rotura,1*(image_xscale*5));
	explo.radio = 40*image_xscale;
	explo.col = make_color_rgb(50,32,67);
}