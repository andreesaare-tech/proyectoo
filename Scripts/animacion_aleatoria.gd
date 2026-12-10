extends AnimatedSprite2D
## Empieza la animación en un frame al azar para que los árboles y el fuego
## no se muevan todos al mismo tiempo (se ve más natural).


func _ready() -> void:
	var total := sprite_frames.get_frame_count(animation)
	frame = randi() % total
	play()
