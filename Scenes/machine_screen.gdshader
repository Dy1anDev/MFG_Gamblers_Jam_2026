shader_type canvas_item;


uniform sampler2D tex : repeat_enable;
uniform float num_rows = 10;
uniform float y_offset = 0.0;

void fragment() {
	vec2 uv = UV;
	uv.y /= num_rows;
	uv.y += y_offset;
	COLOR.rgb *= texture(tex, uv).rgb;
}
