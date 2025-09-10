shader_type spatial;
render_mode depth_prepass_alpha, cull_disabled;

// --- Curvature Controls ---
uniform bool CURVATURE_ACTIVE = true;

// Vertical curvature: -1 = down, 1 = up
uniform float CURVATURE_VERTICAL : hint_range(-1.0, 1.0) = 0.0;
// Horizontal curvature: -1 = left, 1 = right
uniform float CURVATURE_HORIZONTAL : hint_range(-1.0, 1.0) = 0.0;

// Curvature intensity (like power)
uniform float CURVATURE_POWER : hint_range(0.0, 10.0) = 0.0;

// Curvature distance slider
uniform float CURVATURE_DISTANCE : hint_range(1.0, 50.0) = 25.0;

// --- PBR Parameters ---
uniform vec4 albedo_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform sampler2D albedo_texture : source_color;

uniform float metallic : hint_range(0.0, 1.0) = 0.0;
uniform float roughness : hint_range(0.0, 1.0) = 0.5;

uniform float ao_strength : hint_range(0.0, 1.0) = 1.0;
uniform sampler2D ao_texture;

// --- Vertex deformation (curvature effect) ---
void vertex() {
	if (CURVATURE_ACTIVE) {
		// Camera position in world space
		vec3 camera_pos = (inverse(VIEW_MATRIX) * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
		vec3 world_vertex = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;

		// Distance from camera (normalized by curvature distance)
		float dist = length(camera_pos - world_vertex) / CURVATURE_DISTANCE;

		// Apply vertical and horizontal curvature
		VERTEX.y += CURVATURE_VERTICAL * pow(dist, CURVATURE_POWER);
		VERTEX.x += CURVATURE_HORIZONTAL * pow(dist, CURVATURE_POWER);
	}
}

// --- Fragment shading ---
void fragment() {
	// Albedo
	vec4 tex_albedo = texture(albedo_texture, UV) * albedo_color;
	ALBEDO = tex_albedo.rgb;

	// Alpha cutout (optional)
	if (tex_albedo.a < 0.3) {
		discard;
	}
	ALPHA = tex_albedo.a;

	// Metallic & Roughness
	METALLIC = metallic;
	ROUGHNESS = roughness;

	// Ambient Occlusion
	float tex_ao = texture(ao_texture, UV).r;
	AO = mix(1.0, tex_ao, ao_strength);
}
