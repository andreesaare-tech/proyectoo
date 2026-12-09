class_name FV_ATTACK_EFECT
extends Area2D

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var sprite_2d: Sprite2D = $Sprite2D

const VELOCIDAD = 200.0 # Qué tan rápido viaja el corte
const DURACION = 0.5 # Segundos que dura antes de desaparecer

var direction = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio_stream_player_2d.play()
	# Se borra solo después de un rato, para que no viaje para siempre.
	get_tree().create_timer(DURACION).timeout.connect(queue_free)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Si el sprite está volteado, el corte viaja a la izquierda.
	if sprite_2d.flip_h == true:
		direction = -1
	else:
		direction = 1

	position.x += direction * VELOCIDAD * delta


# Cuando el corte toca un cuerpo (señal body_entered del Area2D)
func _on_body_entered(body: Node2D) -> void:
	# Si es un enemigo (tiene la función recibir_dano), le hace daño.
	if body.has_method("recibir_dano"):
		body.recibir_dano(1)
		queue_free()
	# Si choca contra el mapa (una pared), desaparece.
	elif body is TileMapLayer:
		queue_free()
