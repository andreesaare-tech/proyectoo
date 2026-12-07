extends Area2D


@onready var timer: Timer = $Timer


func _on_body_entered(body: Node2D) -> void:
	print("haz muerto")
	Global.vidas -= 1
	print("Vidas: ", Global.vidas)
	if Global.vidas <= 0:
		print("¡Game Over!")
		Global.vidas = 3
	timer.start()


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
