shader_type canvas_item;

uniform sampler2D noise;

void vertex() {
	
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 noise_value = texture(noise, UV);
	//COLOR = noise_value;
	
	if (noise_value.r > 0.0 && noise_value.r <= 0.2) {
		COLOR = vec4(0.1,0.1,0.1,1);
	} else if (noise_value.r > 0.2 && noise_value.r <= 0.4) {
		COLOR = vec4(0.3,0.3,0.3,1);
	} else if (noise_value.r > 0.4 && noise_value.r <= 0.6) {
		COLOR = vec4(0.5,0.5,0.5,1);
	}
	
	//if (noive_value.r > 0 && noive_value <= 0.2) {
		
	//}
	//COLOR = clamp(vec4(texture(noise, UV)), vec4(0.4,0.4,0.4,1),vec4(1,1,1,1));
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
