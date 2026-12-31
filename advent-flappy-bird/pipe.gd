extends Area2D

signal hit
signal scored

func _on_body_entered(body):
	hit.emit()

func _on_score_area_body_entered(body):
	if not $ScoreArea/coin.visible: return
	scored.emit()
	$ScoreArea/coin.hide()
func _ready() -> void:
	$ScoreArea.position.y += randf_range(-50.0, 50.0)
	$ScoreArea.position.x += randf_range(-50.0, 50.0)
