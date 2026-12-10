extends AnimatableBody2D
## PLATAFORMA QUE SE CAE
## Cuando el jugador se para encima, tiembla un momento y se cae al agua.
## Después de unos segundos vuelve a aparecer en su lugar.

@export var tiempo_temblor := 0.45 ## Segundos que tiembla antes de caer
@export var tiempo_volver := 2.5 ## Segundos que tarda en volver a aparecer

var inicio: Vector2
var activa := false

@onready var sprite: Sprite2D = $Sprite2D
@onready var colision: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	inicio = position
	$Detector.body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if activa or body.name != "Player":
		return
	activa = true
	# 1) Tiembla
	var temblor := create_tween()
	for i in 4:
		temblor.tween_property(sprite, "position:x", 1.0, tiempo_temblor / 8.0)
		temblor.tween_property(sprite, "position:x", -1.0, tiempo_temblor / 8.0)
	temblor.tween_property(sprite, "position:x", 0.0, 0.01)
	await temblor.finished
	# 2) Se cae y desaparece
	var caer := create_tween()
	caer.tween_property(self, "position:y", inicio.y + 160.0, 0.8).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	caer.parallel().tween_property(self, "modulate:a", 0.0, 0.8)
	await caer.finished
	colision.set_deferred("disabled", true)
	# 3) Vuelve a su lugar
	await get_tree().create_timer(tiempo_volver).timeout
	position = inicio
	colision.set_deferred("disabled", false)
	var aparecer := create_tween()
	aparecer.tween_property(self, "modulate:a", 1.0, 0.3)
	await aparecer.finished
	activa = false
