extends CanvasLayer
## FRASE SECRETA
## Cada moneda que recoges destapa una letra de la frase (arriba en la pantalla).
## Cuando la completas, pasas al siguiente nivel.
## OJO: pon en el nivel tantas monedas como letras tenga la frase (sin contar espacios).

@export_multiline var frase := "NO BOTAR BASURA\nCUANDO VIAJES" ## Frase (Enter = otra línea)
@export_file("*.tscn") var siguiente_nivel := "res://Scenese/nivel_2.tscn" ## A dónde pasa al completarla (vacío = último nivel)
@export var corazon_lleno: Texture2D ## Corazón de vida
@export var corazon_vacio: Texture2D ## Corazón de vida perdida
@export_multiline var mensaje_final := "¡GANASTE!\n¡SALVASTE EL BOSQUE!" ## Se muestra si es el último nivel

var letras = 0 # Cuántas letras se han destapado
var total = 0 # Cuántas letras tiene la frase

@onready var texto: Label = $Texto
@onready var mensaje: Label = $Mensaje
@onready var corazones = $Vidas.get_children()


func _ready() -> void:
	add_to_group("palabra") # Así las monedas pueden encontrar este nodo
	# Cuenta las letras (los espacios y saltos de línea no cuentan)
	for letra in frase:
		if letra != " " and letra != "\n":
			total += 1
	# Si moriste pero te quedan vidas, recupera las letras que ya tenías.
	letras = min(Global.monedas_recogidas.size(), total)
	actualizar()


# Muestra las vidas con corazones: llenos = vidas que te quedan.
func _process(_delta: float) -> void:
	for i in corazones.size():
		if i < Global.vidas:
			corazones[i].texture = corazon_lleno
		else:
			corazones[i].texture = corazon_vacio


# La llama cada moneda cuando el jugador la recoge.
func sumar_letra() -> void:
	if letras >= total:
		return
	letras += 1
	actualizar()
	if letras == total:
		ganar()


# Muestra las letras destapadas y rayitas para las que faltan: NO BO___ ______
func actualizar() -> void:
	var resultado = ""
	var contador = 0
	for letra in frase:
		if letra == "\n":
			resultado += "\n"
		elif letra == " ":
			resultado += "  "
		else:
			if contador < letras:
				resultado += letra
			else:
				resultado += "_"
			contador += 1
	texto.text = resultado


func ganar() -> void:
	mensaje.visible = true
	# Si no hay siguiente nivel, es el final del juego: muestra el mensaje y se queda ahí.
	if siguiente_nivel == "":
		mensaje.text = mensaje_final
		return
	await get_tree().create_timer(2.5).timeout
	Global.monedas_recogidas.clear() # El siguiente nivel empieza sin letras
	get_tree().change_scene_to_file(siguiente_nivel)
