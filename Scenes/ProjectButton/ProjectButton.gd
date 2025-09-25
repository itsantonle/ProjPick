extends TextureButton

class_name ProjectButton

@export var prompt_information: ProjectButtonResource
@onready var sound: AudioStreamPlayer2D = $Sound
@onready var warning: Label = $Warning

var is_confusion: bool = false

const PROJECTBTNGROUP: String = "ProjectBtnGroup"


func _enter_tree() -> void:
	SignalHub.on_increment_time.connect(on_increment_time)

func on_increment_time(amount:int) -> void: 
	#if prompt_information.deadline_day == StatusManager._cur_day and prompt_information.deadline_time >= StatusManager._cur_time: 
		#queue_free()
		#StatusManager._missed_projects +=1
		pass
		
func _ready() -> void:
	StatusManager._total_projects +=1
	print("TOTAL PROJECTS: " , StatusManager._total_projects)
	add_to_group(PROJECTBTNGROUP)

func make_confusion() -> void: 
	if !is_inside_tree(): 
		return
	#disabled = true 
	sound.stream = GameManager.MAGIC_UI_SOUND
	sound.play()
	is_confusion = true
	texture_normal = GameManager.SOC_BTN_TOO_CONFUSED
	

func return_to_original() -> void: 
	if !is_inside_tree(): 
		return
	is_confusion = false
	texture_normal = GameManager.PROJ_BTN_TEXT_WHITE
	
func _on_mouse_entered() -> void:
 # Stop any ongoing tween
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	
func _on_mouse_exited() -> void:

	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)



func _on_pressed() -> void:
	warning.hide()
	if is_confusion: 
		sound.stream = GameManager.NEGATIVE_CLICK
		sound.play()
	else: 
		sound.stream = (GameManager.WRTING_SOUND)
		sound.play()
		SignalHub.emit_on_show_prompt_info(prompt_information)
