extends Control



func _on_repetir_pressed() -> void:
	get_tree().reload_current_scene()

func _on_salir_pressed() -> void:
	get_tree().change_scene_to_file("res://Menú/menu.tscn")
