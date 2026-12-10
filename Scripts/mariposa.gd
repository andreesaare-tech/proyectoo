extends AnimatedSprite2D
## MARIPOSA: vuela dando vueltas alrededor del lugar donde la pongas.
## Cambia "animation" en el Inspector para escoger el color (rosa, amarilla o azul).

@export var radio := Vector2(22, 9) ## Qué tan lejos vuela (ancho, alto)
@export var rapidez := 1.2

var origen: Vector2
var t := 0.0


func _ready() -> void:
	origen = position
	t = randf() * TAU
	speed_scale = randf_range(1.6, 2.4)
	play()


func _process(delta: float) -> void:
	t += delta * rapidez
	var nueva := origen + Vector2(sin(t) * radio.x, sin(t * 2.0) * radio.y + sin(t * 7.0) * 2.0)
	flip_h = nueva.x < position.x
	position = nueva
