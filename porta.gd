extends Node2D

var perto_da_porta := false
var aberta := false

func _process(delta):
	if perto_da_porta and Input.is_action_just_pressed("interagir"):
		abrir_porta()

func abrir_porta():
	if not aberta:
		aberta = true
		print("Porta aberta")
		$ColorRect.visible = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	perto_da_porta = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	perto_da_porta = false
