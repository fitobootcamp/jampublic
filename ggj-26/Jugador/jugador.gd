extends CharacterBody2D

@export var velocidad = 300
@export var vida = 1
@export var ataque = 1

func _ready() -> void:
	$AnimatedSprite2D.play("derechaidle")
	$carita.texture = Globals.cara
	if Globals.cara:
		$carita.scale = Vector2(0.1,0.1)
	if Globals.multipliers:
		velocidad += Globals.multipliers["vel"]*10
		vida += Globals.multipliers["vida"]/2
		ataque += Globals.multipliers["atk"]/2
func _process(_delta: float) -> void:
	
	
	##MOVIMIENTO
	var move_vector = Input.get_vector("izquierda","derecha","arriba","abajo")

	velocity = move_vector * velocidad
	
	if velocity.x > 0:
		$AnimatedSprite2D.play("derecha")
	elif velocity.x < 0:
		$AnimatedSprite2D.play("izquierda")
	elif velocity.y != 0:
		if $AnimatedSprite2D.animation.contains("izquierda"):
			$AnimatedSprite2D.play("izquierda")
		else:
			$AnimatedSprite2D.play("derecha")
	elif !$AnimatedSprite2D.animation.contains("idle"):
		$AnimatedSprite2D.play($AnimatedSprite2D.animation+"idle")
	
	move_and_slide()

##COMBATE
func recibir_daño(ataque_enemigo):
	vida -= ataque_enemigo #Daño recibido
	print("Jugador: Daño", vida)
	#$BarraVida.value +=1 #Barra de Vida: Cambia texturas de corazones
	if vida <= 0:
		print("GAME OVER")
		$"../CanvasLayer/gameover".visible=true
		velocidad=0
		#await get_tree().create_timer(0.2).timeout #Tiempo de Espera
		#get_tree().change_scene_to_file("res://Escenas/game_over.tscn") #Cambiar a Escena GameOVer
