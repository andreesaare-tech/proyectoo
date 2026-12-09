class_name FV_PLAYER
extends CharacterBody2D


@export var attack_efect_scene:PackedScene
var facing_direction = 1
#crear la variable que permita instanciar 
var is_attcking: bool=false
const SPEED = 200.0
const JUMP_VELOCITY = -400.0
#Crear una referencia al nudo de animacion
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func create_attck_effect():
	#Si no se asignó la escena en el Inspector, no hace nada (evita que el juego se cierre)
	if attack_efect_scene == null:
		print("Falta asignar attack_efect_scene en el Inspector del Player")
		return
	#almacenar la instancia de la escena
	var attack_effect =attack_efect_scene.instantiate()
	#agregamos esta instancia al arbol de nodos de la escena actua
	get_tree().current_scene.add_child(attack_effect)
	#Asignar una principal global
	attack_effect.global_position = global_position + Vector2(12 * facing_direction, 2)
	#El corte mira hacia el mismo lado que el jugador (flip_h decide su direccion)
	attack_effect.sprite_2d.flip_h = facing_direction == -1
	

#Referencia al RayCast que usa el jugador para atacar (tecla E)
@onready var ray_ataque: RayCast2D = $RayCastAtaque

const ALCANCE_ATAQUE = 20.0 # Qué tan lejos llega el ataque (píxeles)
var puede_atacar = true



func _physics_process(delta: float) -> void:
	
	#Solo ataca si no está atacando ya (espera a que termine la animacion)
	if Input.is_action_just_pressed("ATACAR") and not is_attcking:
		is_attcking =true
		create_attck_effect()
		animated_sprite_2d.play("attack")

	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("SALTAR") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$SonidoSalto.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("IZQUIERDA", "DERECHA")
	#Guardar hacia donde mira (si está quieto, sigue mirando al mismo lado)
	if direction <0:
		facing_direction = -1
	elif direction >0:
		facing_direction= 1
	animated_sprite_2d.flip_h = facing_direction == -1
		
		
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

#Controlar la direccion hacia donde mira el personaje
	if direction !=0:
		animated_sprite_2d.flip_h = direction <0
		#El RayCast de ataque apunta hacia donde mira el personaje
		ray_ataque.target_position = Vector2(ALCANCE_ATAQUE * sign(direction), 0)


		

#Llamar las animaciones de salto y movimiento
	if not is_attcking:

		if not is_on_floor():
			animated_sprite_2d.play("jump")
		elif direction !=0:
			animated_sprite_2d.play("run")
		else:
			animated_sprite_2d.play("idle")
	
	move_and_slide()


#El jugador ataca: si el RayCast toca a un enemigo, le hace daño
func atacar() -> void:
	if not puede_atacar:
		return
	puede_atacar = false
	$SonidoAtaque.play()
	ray_ataque.force_raycast_update()
	if ray_ataque.is_colliding():
		var objetivo = ray_ataque.get_collider()
		if objetivo.has_method("recibir_dano"):
			objetivo.recibir_dano(1)
	#Pequeña espera para no poder atacar sin parar
	await get_tree().create_timer(0.3).timeout
	puede_atacar = true


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation=="attack":
		is_attcking = false
