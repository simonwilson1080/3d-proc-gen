extends Node3D

@export var terrain_noise: FastNoiseLite
@export var world_size: int = 48
@export var noise_scale: float = 4.5
@export var base_height: int = -2
@export var height_amplitude: float = 4.0
@export var world_bottom: int = -24
@export var dirt_depth: int = 3

@onready var grid_map: GridMap = $GridMap


func _ready() -> void:
	generate_world()


func generate_world() -> void:
	if terrain_noise == null:
		push_error("Terrain noise is not assigned.")
		return

	grid_map.clear()

	var half_size := int(world_size / 2)
	for x in range(-half_size, half_size):
		for z in range(-half_size, half_size):
			var noise_value := terrain_noise.get_noise_2d(x * noise_scale, z * noise_scale)
			var surface_y := base_height + roundi(noise_value * height_amplitude)

			for y in range(world_bottom, surface_y + 1):
				var block_id := 2
				if y == surface_y:
					block_id = 0
				elif y >= surface_y - dirt_depth:
					block_id = 1
				grid_map.set_cell_item(Vector3i(x, y, z), block_id)
