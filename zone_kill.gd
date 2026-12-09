extends Area2D


func _on_body_entered(body: Node2D) -> void:
	# Solo le hace daño al jugador (no al slime ni a otras cosas).
	if body.name != "Player":
		return
	print("haz muerto")
	Global.perder_vida()


func _on_timer_timeout() -> void:
	pass # El reinicio del nivel ahora lo hace Global.perder_vida()
