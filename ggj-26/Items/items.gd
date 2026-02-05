extends Node2D
class_name Items
var tipo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tipo=Globals.Delementos.keys().pick_random()
	$Sprite2D.texture=load(Globals.Delementos[tipo]["icono"])
	print("Existo")
	pass
func	 _process(delta: float) -> void:
	$Sprite2D.texture=load(Globals.Delementos[tipo]["icono"])
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name=="jugador":
		print("me muero")
		Globals.Delementos[tipo]["cantidad"]+=1
		queue_free()
