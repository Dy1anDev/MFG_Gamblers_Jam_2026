shader_type canvas_item;

// Controls how many times the texture repeats horizontally and vertically
uniform vec2 tiling = vec2(10.0, 10.0);
// Controls the direction and speed of the scroll
uniform vec2 scroll_speed = vec2(0.1, 0.1);
// Optional tint color
uniform vec4 tint_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);

void fragment() {
	// Multiply UV by tiling to repeat, then offset by TIME * scroll_speed to animate
	vec2 tiled_uv = (UV * tiling) + (TIME * scroll_speed);
	
	// Sample the texture and apply the tint
	COLOR = texture(TEXTURE, tiled_uv) * tint_color;
}
