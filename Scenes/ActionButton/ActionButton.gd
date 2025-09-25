extends TextureButton
class_name ActionBtn
@export var text: Texture2D
@export var btn_name: String = "Action"

@onready var sound: AudioStreamPlayer2D = $Sound
@onready var action_name_label: Label = $ActionNameLabel
var hoverable: bool = true 

func _ready() -> void:
	if !btn_name: 
		btn_name = ""
	action_name_label.text = btn_name 
	texture_normal = text
	

func play_sound(aud: AudioStream) -> void: 
	sound.stream = aud
	sound.play()
	
func _on_mouse_entered() -> void:
	if !hoverable: 
		return 

	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	
func _on_mouse_exited() -> void:
	if !hoverable: 
		return 
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
