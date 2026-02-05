extends Button
var ojos_array = []
var bocas_array = []


func _on_pressed() -> void:
	mates()
	screen()
	await screen() 
	Input.set_custom_mouse_cursor(null)
	get_tree().change_scene_to_file("res://Nivel/nivel.tscn")
	#$"../Mascaragris".texture = Globals.cara
	pass # Replace with function body.
func screen():
	await RenderingServer.frame_post_draw  # wait until the frame is drawn
	var img: Image = get_viewport().get_texture().get_image()
	var shaper = $"../Area2D/CollisionShape2D".shape
	var sizes = Vector2i(shaper.extents * 2)
	var pos = Vector2i($"../Area2D/CollisionShape2D".global_position - shaper.extents)
	var region: Rect2i = Rect2i(pos, sizes)
	var cropped_img: Image = img.get_region(region)
	var texture = ImageTexture.create_from_image(cropped_img)
	#var newtexture = TextureRect.new()
	#newtexture.texture = texture
	#add_child(newtexture)
	#newtexture.global_position = Vector2(0,0)
	Globals.cara = texture
func elementos(_elemento):
	match Globals.Delementos[_elemento]["tipo"]:
		"ojo":
			ojos_array.append(_elemento)
		"boca":
			bocas_array.append(_elemento)
			
	pass
func mates():
	var bonos = ojosm()
	bonos = bocam(bonos)
	print(bonos)
	Globals.multipliers = bonos
	pass
func ojosm():
	var atk = 0
	var vel = 0
	var vid = 0

	for i in ojos_array:
		var multil = Globals.Delementos[i]["multi"]
		match Globals.Delementos[i]["bonificacion"]:
			"fuerza":
				atk += multil
			"vida":
				vel += multil
			"velocidad":
				vid += multil
	return {
			"atk": atk,
			"vel": vel,
			"vida": vid
		}	
func bocam(_array):	
	
	for i in bocas_array:
		var multil = Globals.Delementos[i]["multi"]
		_array["atk"] *= multil
		_array["vel"] *= multil
		_array["vida"] *= multil
	return _array	
##func ojosm():
	#if Globals.Delementos[ojos_array[0]]["nombre"] != Globals.Delementos[ojos_array[1]]["nombre"]:
		#pass
	#else:
		#var sumaojos = ojos_array[0] + ojos_array[1]
		
		
		
		
		
		
		
		
