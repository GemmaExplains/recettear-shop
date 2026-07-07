shader_type spatial;
render_mode unshaded, blend_add, depth_draw_never, cull_disabled, fog_disabled;
uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
vec3 lin2srgb(vec3 c) {
	return mix(c * 12.92, 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055, step(0.0031308, c));
}
vec3 srgb2lin(vec3 c) {
	return mix(c / 12.92, pow((c + 0.055) / 1.055, vec3(2.4)), step(0.04045, c));
}
void fragment() {
	vec3 dst = clamp(texelFetch(screen_tex, ivec2(FRAGCOORD.xy), 0).rgb, 0.0, 1.0);
	vec3 sum = min(lin2srgb(dst) + COLOR.rgb, 1.0);   // retail: src·1 + dst·1, clamped, in sRGB
	ALBEDO = max(srgb2lin(sum) - dst, vec3(0.0));     // the linear delta that lands on that sum
	ALPHA = 1.0;
}
