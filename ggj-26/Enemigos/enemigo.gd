extends CharacterBody2D
class_name Enemigo

@export var vida = 1
@export var ataque = 1
var jugador
var combate = false

##COMBATE
func _on_combate_body_entered(body: Node2D) -> void:
	if body.name=="jugador":
		combate = true
		body.recibir_daño(ataque)
		jugador=body

func _on_combate_body_exited(body: Node2D) -> void:
	if body.name=="jugador":
		combate = false

func _process(_delta: float) -> void:
		
	if Input.is_action_just_pressed("mouse izquierdo"):
		if combate == true:
			recibir_daño()

func recibir_daño():
	vida -= jugador.ataque
	print("Enemigo: ",vida," vidas")
	#$BarraVida.value +=1 #Barra de Vida: Cambia texturas de corazones
	if vida <= 0:
		print("Enemigo derrotado")
		var objeto=load("uid://dhtopxrb61rsy")
		var instancia=objeto.instantiate()
		get_tree().current_scene.add_child(instancia)
		instancia.global_position=self.global_position
		instancia.z_index=10
		queue_free()
