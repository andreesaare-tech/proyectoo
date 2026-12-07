extends Area2D


func _on_body_entered(body: Node2D) -> void:
	print("" + body.name)
	$AudioStreamPlayer2D.play()  # Suena la moneda
	hide()  # La moneda se esconde
	$CollisionShape2D.set_deferred("disabled", true)  # Ya no se puede tocar otra vez
	await $AudioStreamPlayer2D.finished  # Espera a que termine el sonido
	queue_free()  # Ahora sí se borra
