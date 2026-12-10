extends Area2D
## FUEGO: si el jugador lo toca, pierde una vida (igual que la ZoneKill).


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Solo le hace daño al jugador (no al slime ni a otras cosas).
	if body.name != "Player":
		return
	print("¡Te quemaste!")
	Global.perder_vida()
