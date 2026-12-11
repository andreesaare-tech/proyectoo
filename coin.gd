extends Area2D

var recogida = false # Para no contar la misma moneda dos veces


func _ready() -> void:
	# Si ya la habías agarrado antes de morir, no vuelve a aparecer.
	if Global.monedas_recogidas.has(str(get_path())):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	# Solo el jugador puede recoger monedas (el slime no).
	if body.name != "Player" or recogida:
		return
	recogida = true
	print("" + body.name)
	# La guarda en Global para que no se pierda si el jugador muere.
	Global.monedas_recogidas.append(str(get_path()))
	# Avisa a la palabra de abajo que destape la siguiente letra.
	get_tree().call_group("palabra", "sumar_letra")
	$AudioStreamPlayer2D.play()  # Suena la moneda
	hide()  # La moneda se esconde
	$CollisionShape2D.set_deferred("disabled", true)  # Ya no se puede tocar otra vez
	await $AudioStreamPlayer2D.finished  # Espera a que termine el sonido
	queue_free()  # Ahora sí se borra
