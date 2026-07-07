shader_type spatial;
render_mode cull_back, diffuse_lambert, specular_disabled;
uniform vec4 base_color : source_color = vec4(1.0);
uniform sampler2D base_tex : source_color, hint_default_white;
uniform bool use_tex = false;
uniform bool use_uv = false;
uniform float tex_scale = 0.3;
uniform float brightness = 2.0;   // the MODULATE2X x2 — Recettear's base-pass trick
varying vec3 w_pos;
varying vec3 w_norm;
void vertex() {
	w_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	w_norm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}
void fragment() {
	vec3 c = base_color.rgb;
	if (use_tex) {
		if (use_uv) {
			c *= texture(base_tex, UV).rgb;
		} else {
			vec3 bw = abs(w_norm);
			bw /= (bw.x + bw.y + bw.z);
			vec3 p = w_pos * tex_scale;
			c *= texture(base_tex, p.zy).rgb * bw.x
			   + texture(base_tex, p.xz).rgb * bw.y
			   + texture(base_tex, p.xy).rgb * bw.z;
		}
	}
	ALBEDO = c * brightness;
	ROUGHNESS = 0.95;
}
