extends Node

const VIDAS_INICIALES = 3

var vidas = VIDAS_INICIALES
var muriendo = false # Evita perder dos vidas por el mismo golpe
var monedas_recogidas = [] # Monedas que ya agarraste en este nivel (se guardan aunque mueras)


# La llaman la ZoneKill del suelo y la Killzone del slime cuando tocan al jugador.
func perder_vida() -> void:
	if muriendo:
		return
	muriendo = true
	vidas -= 1
	print("Vidas: ", vidas)
	if vidas <= 0:
		game_over()
		return
	# Espera un momento y reinicia el nivel.
	await get_tree().create_timer(0.6).timeout
	muriendo = false
	get_tree().reload_current_scene()


# Se acabaron las vidas: pantalla negra con "¡HAS MUERTO!" y se empieza de cero.
func game_over() -> void:
	print("¡Game Over!")
	var pantalla = load("res://Scenese/game_over.tscn").instantiate()
	get_tree().root.add_child(pantalla)
	get_tree().paused = true # Congela el juego detrás de la pantalla negra
	await get_tree().create_timer(3.0).timeout
	get_tree().paused = false
	pantalla.queue_free()
	vidas = VIDAS_INICIALES # Se reinicia con 3 vidas
	monedas_recogidas.clear() # Sin vidas: se borran las letras y empiezas de cero
	muriendo = false
	get_tree().reload_current_scene()
