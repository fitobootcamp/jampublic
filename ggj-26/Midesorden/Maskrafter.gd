extends Node2D

var llave
var inside = false
var cantidades = {
	"ojo" : 0,
	"boca" : 0
}

#señal cuando seleccionas un item de la lista
func _on_item_list_item_selected(index: int) -> void:
	llave = $ItemList.get_item_metadata(index)
	print("funciona")	
	#spawnimage($ItemList.get_item_metadata(index))
	Input.set_custom_mouse_cursor(load(Globals.Delementos[llave]["icono"]))
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and inside:
		spawnimage(llave)
	
	
		
#funcion para agregar elementos visuales
func spawnimage(_llave):
	
	if Globals.Delementos[_llave]["cantidad"] != 0 and cantidades[Globals.Delementos[_llave]["tipo"]] < Globals.Delementos[_llave]["limite"]  :
		cantidades[Globals.Delementos[_llave]["tipo"]] +=1
		var imagen = TextureRect.new()
		Globals.Delementos[_llave]["cantidad"] -= 1
		imagen.texture =  load(Globals.Delementos[_llave]["icono"])
		add_child(imagen)
		if cantidades[Globals.Delementos[_llave]["tipo"]] >1:
			imagen.flip_h = true
		imagen.position = get_global_mouse_position()
		
		$Button.elementos(_llave)
	if Globals.Delementos[_llave]["cantidad"] == 0:
		Input.set_custom_mouse_cursor(null)

func _on_area_2d_mouse_entered() -> void:
	inside = true
	
	pass # Replace with function body.


func _on_area_2d_mouse_exited() -> void:
	inside = false
	
	pass # Replace with function body.
