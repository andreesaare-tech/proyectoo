extends CanvasLayer
## FONDO DE INCENDIO con efecto parallax.
## - Siempre llena toda la pantalla, sin importar el zoom de la cámara.
## - Cada capa se mueve a distinta velocidad cuando el jugador camina:
##       cielo (muy lento) -> montañas (lento) -> bosque en llamas (más rápido)

## Qué tanto se mueve cada capa: 0 = quieta, 1 = igual que el mundo.
@export var velocidades: Array[float] = [0.02, 0.08, 0.2]

const ANCHO := 480.0 # Tamaño de las imágenes del fondo (en píxeles)
const ALTO := 270.0

@onready var capas: Array[TextureRect] = [$Cielo, $Montanas, $Bosque]


func _process(_delta: float) -> void:
	var pantalla := get_viewport().get_visible_rect().size
	# Escala entera para que los píxeles se vean nítidos y llenen el alto.
	var escala := ceilf(pantalla.y / ALTO)
	var camara := get_viewport().get_camera_2d()
	var cam_x := camara.get_screen_center_position().x if camara else 0.0

	for i in capas.size():
		var capa := capas[i]
		capa.scale = Vector2(escala, escala)
		capa.size = Vector2(pantalla.x / escala + ANCHO * 2.0, ALTO)
		var desplazamiento := fposmod(cam_x * velocidades[i], ANCHO)
		# Pegado abajo: el bosque siempre se ve en la parte de abajo de la pantalla.
		capa.position = Vector2(-desplazamiento * escala, pantalla.y - ALTO * escala)
