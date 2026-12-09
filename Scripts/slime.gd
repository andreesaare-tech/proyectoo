extends CharacterBody2D

# ENEMIGO SLIME
# - Patrulla de un lado a otro.
# - Usa dos RayCast2D (izquierda y derecha) para "ver" las paredes y darse vuelta:
#       pared <- RayCastIzquierda -- SLIME -- RayCastDerecha -> pared
# - Recibe daño cuando el jugador lo ataca (tecla E). Con 0 de vida, muere.
# - Si toca al jugador, el jugador pierde una vida (nodo Killzone).

const VELOCIDAD = 30.0

@export var vida = 3 # Golpes que aguanta el slime
@export var distancia_patrulla = 40.0 # Cuánto se aleja (en píxeles) de donde empieza

var direccion = 1 # 1 = derecha, -1 = izquierda
var inicio_x = 0.0
var golpeado = false
var muerto = false

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_derecha: RayCast2D = $RayCastDerecha
@onready var ray_izquierda: RayCast2D = $RayCastIzquierda


func _ready() -> void:
	inicio_x = position.x


func _physics_process(delta: float) -> void:
	if muerto or golpeado:
		return

	# Si el RayCast de la derecha toca una pared (o se alejó mucho), se devuelve.
	if direccion == 1 and (_toca_pared(ray_derecha) or position.x > inicio_x + distancia_patrulla):
		direccion = -1
	elif direccion == -1 and (_toca_pared(ray_izquierda) or position.x < inicio_x - distancia_patrulla):
		direccion = 1

	sprite.flip_h = direccion < 0
	position.x += direccion * VELOCIDAD * delta


func _toca_pared(ray: RayCast2D) -> bool:
	# Solo cuenta como pared el mapa de tiles (no el jugador).
	return ray.is_colliding() and ray.get_collider() is TileMapLayer


# El jugador llama a esta función cuando su RayCast de ataque toca al slime.
func recibir_dano(cantidad: int = 1) -> void:
	if muerto:
		return
	vida -= cantidad
	print("Slime golpeado. Vida: ", vida)
	$SonidoDano.play()
	_destello()

	if vida <= 0:
		morir()
		return

	golpeado = true
	sprite.play("hitdamage")
	await sprite.animation_finished
	golpeado = false
	if not muerto:
		sprite.play("idle")


func morir() -> void:
	muerto = true
	print("¡Slime derrotado!")
	# Ya no hace daño ni choca con nada.
	$Killzone.set_deferred("monitoring", false)
	$CollisionShape2D.set_deferred("disabled", true)
	sprite.play("hitdamage")
	$SonidoMuerte.play()
	# Se desvanece y después se borra.
	var tween = create_tween()
	tween.tween_property(sprite, "modulate:a", 0.0, 0.6)
	await tween.finished
	queue_free()


# Usa el shader "destello.gdshader": pone el sprite blanco y lo regresa a la normalidad.
func _destello() -> void:
	var material_shader := sprite.material as ShaderMaterial
	if material_shader == null:
		return
	var tween = create_tween()
	tween.tween_method(
		func(valor): material_shader.set_shader_parameter("intensidad", valor),
		1.0, 0.0, 0.3
	)
