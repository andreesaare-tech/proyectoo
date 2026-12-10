extends Node2D
## LLUVIA: gotas pixeladas que caen sobre toda la pantalla (va dentro de un CanvasLayer).

@export var cantidad := 170 ## Número de gotas
@export var velocidad := 430.0 ## Qué tan rápido caen
@export var viento := 70.0 ## Inclinación de la lluvia (0 = recta)
@export var color := Color(0.72, 0.84, 0.96, 0.45)

var gotas: Array[Vector3] = [] # x, y, largo


func _ready() -> void:
	var pantalla := get_viewport_rect().size
	for i in cantidad:
		gotas.append(Vector3(randf() * pantalla.x, randf() * pantalla.y, randf_range(3.0, 6.0)))


func _process(delta: float) -> void:
	var pantalla := get_viewport_rect().size
	for i in gotas.size():
		var g := gotas[i]
		g.y += velocidad * delta * (g.z / 4.0)
		g.x += viento * delta
		if g.y > pantalla.y:
			g.y -= pantalla.y + 20.0
			g.x = randf() * pantalla.x
		if g.x > pantalla.x:
			g.x -= pantalla.x
		gotas[i] = g
	queue_redraw()


func _draw() -> void:
	# Tamaño de "píxel" igual al del juego para que la lluvia se vea pixel art.
	var px := ceilf(get_viewport_rect().size.y / 270.0)
	for g in gotas:
		draw_rect(Rect2(floorf(g.x / px) * px, floorf(g.y / px) * px, px, g.z * px), color)
