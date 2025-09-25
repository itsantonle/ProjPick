extends TextureButton

class_name SocialButton
enum SocialButtonType {
	Relationship, 
	Event, 
	None 
}

const GROUP = "SocialBtnGroup"

@export var social_btn_info: SocialButtonResource
@onready var sound: AudioStreamPlayer2D = $Sound
@onready var warning: Label = $Warning

var has_not_been_opened: bool = true

func _ready() -> void:
	add_to_group(GROUP)
	if !social_btn_info: return 
	texture_normal = GameManager.get_social_btn_texture(social_btn_info.type)
	

	
func play_sound(aud: AudioStream) -> void: 
	sound.stream = aud
	sound.play()
	

func despawn_btn() -> void: 
	if social_btn_info.type == SocialButtonType.Relationship: 
		var char = StatusManager.get_rel_enum_from_event(social_btn_info.event_name)
		if StatusManager._characters_relationships.has(char) and StatusManager._characters_relationships[char] > 0: 
			#StatusManager.add_to_character_relationship(char, -1)
			pass
			
	elif social_btn_info.type == SocialButtonType.Event: 
		var evt = StatusManager.get_ev_enum_from_event(social_btn_info.event_name)
		if evt == StatusManager.EventType.TimeEv: 
	
			if StatusManager._cur_time == 24: 
				print("CURRENT TIME FROM SOCIAL BUTN", StatusManager._cur_time)
				StatusManager._cur_time == (24-3)
				SignalHub.emit_on_increment_time(-3)
				
		
		
		elif evt == StatusManager.EventType.ConfEv: 
			SignalHub.emit_on_increment_conf_bar(30)
		elif evt == StatusManager.EventType.EnerEv: 
			SignalHub.emit_on_increment_energy_bar(-30)
	queue_free()

			

func _on_mouse_entered() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	
func _on_mouse_exited() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)


func _on_pressed() -> void:
	warning.hide()
	SignalHub.emit_on_social_btn_pressed(social_btn_info)
	play_sound(GameManager.POSITIVE_CLICK)
