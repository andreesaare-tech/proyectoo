extends CanvasLayer
## MENÚ DE PAUSA: presiona Esc o el botoncito de arriba a la derecha.
## - SEGUIR JUGANDO: quita la pausa.
## - REINICIAR: empieza el nivel otra vez desde cero (3 vidas y sin letras).

@onready var pantalla: Control = $Pantalla


func _ready() -> void:
	pantalla.hide()
	$Pantalla/Botones/Seguir.pressed.connect(seguir)
	$Pantalla/Botones/Reiniciar.pressed.connect(reiniciar)
	$BotonPausa.pressed.connect(cambiar_pausa)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): # La tecla Esc
		cambiar_pausa()
		get_viewport().set_input_as_handled()


# Si está pausado, sigue; si no, pausa.
func cambiar_pausa() -> void:
	if pantalla.visible:
		seguir()
	elif not Global.muriendo: # No se pausa mientras sale "¡HAS MUERTO!"
		pausar()


func pausar() -> void:
	pantalla.show()
	get_tree().paused = true
	$Pantalla/Botones/Seguir.grab_focus()


func seguir() -> void:
	pantalla.hide()
	get_tree().paused = false


func reiniciar() -> void:
	get_tree().paused = false
	Global.vidas = Global.VIDAS_INICIALES
	Global.monedas_recogidas.clear()
	get_tree().reload_current_scene()
