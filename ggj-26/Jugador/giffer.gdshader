shader_type canvas_item;

uniform vec4 target_color : source_color = vec4(0.5, 0.5, 0.5, 1.0); 
uniform float tolerance : hint_range(0.0, 1.0) = 0.5;

void fragment() {
    vec4 tex = texture(TEXTURE, UV);

    float diff = distance(tex.rgb, target_color.rgb);

    if (diff < tolerance) {
        tex.a = 0.0;
    }

    COLOR = tex;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
