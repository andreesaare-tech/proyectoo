extends Node

const VIDAS_INICIALES = 3

var vidas = VIDAS_INICIALES
var muriendo = false # Evita perder dos vidas por el mismo golpe


# La llaman la ZoneKill del suelo y la Killzone del slime cuando tocan al jugador.
func perder_vida() -> void:
	if muriendo:
		return
	muriendo = true
	vidas -= 1
	print("Vidas: ", vidas)
	if vidas <= 0:
		print("¡Game Over!")
		vidas = VIDAS_INICIALES # Se reinicia con 3 vidas
	# Espera un momento y reinicia el nivel.
	await get_tree().create_timer(0.6).timeout
	muriendo = false
	get_tree().reload_current_scene()
