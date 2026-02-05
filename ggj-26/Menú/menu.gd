extends Control


func _on_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://Nivel/nivel.tscn")


func _on_salir_pressed() -> void:
	get_tree().quit()


func _on_creditos_pressed() -> void:
	$creditos2.visible=true

func _on_cerrar_pressed() -> void:
	$creditos2.visible=false
