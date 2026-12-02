extends VBoxContainer

const GAME_SCENE := "res://Scenes/world.tscn"
const CREDITS_SCENE := "res://Scenes/GodotCredits.tscn"


func _on_start_pressed() -> void:
	_change_scene(GAME_SCENE)


func _on_credits_pressed() -> void:
	_change_scene(CREDITS_SCENE)


func _change_scene(scene_path: String) -> void:
	var error := get_tree().change_scene_to_file(scene_path)
	if error != OK:
		push_error("Could not open scene '%s' (error %d)." % [scene_path, error])
