extends Control
class_name ProgressDay
signal animation_finished 
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var playing: bool = false 

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	hide()
	emit_signal("animation_finished")
	playing = false 

func play_animation() -> void: 
	show()
	animation_player.play("default")
	playing = true
