extends MarginContainer
class_name SideBar
enum SpawnBtnType {
	SocialBTN,
	ProjectBTN
}
const PROJECT_BUTTON = preload("res://Scenes/ProjectButton/ProjectButton.tscn")
const SOCIAL_BUTTON = preload("res://Scenes/SocialButton/SocialButton.tscn")

@onready var button_container: VBoxContainer = $ScrollContainer/ButtonContainer
@onready var sound: AudioStreamPlayer = $Sound
@onready var bg_sound: AudioStreamPlayer = $BGSound

var project_resources: Array[ProjectButtonResource] = []
var social_button_resources: Array[SocialButtonResource] = []
var ids : Array = []
var sb_ids: Array = []
var make_confused: bool = false
func _enter_tree() -> void:
	SignalHub.on_increment_time.connect(on_increment_time)
	SignalHub.on_increment_conf_bar.connect(on_increment_conf_bar)

func _exit_tree() -> void:
	SignalHub.on_increment_conf_bar.disconnect(on_increment_conf_bar)
	SignalHub.on_increment_time.disconnect(on_increment_time)

func _ready() -> void:
	for i in 50:
		var path = "res://Resources/ProjectsResources/Project_%d.tres" % (i + 1)
		var res = load(path)
		if res is ProjectButtonResource:
			project_resources.append(res)
			
	for i in 23: 
		var path = "res://Resources/SocialButtonResources/Event_%d.tres" % (i + 1)
		var res_S = load(path)
		if res_S is SocialButtonResource:
			social_button_resources.append(res_S)

func on_increment_conf_bar(amount:int): 
	
	if StatusManager._conf_val >= 80: 
		# 50 percent chance to make button be confused
		make_confused = true
	elif StatusManager._conf_val + amount < 80: 
		make_confused = false 
	print("make confused", make_confused)
	#call_deferred("implement_confusion")

		
func implement_confusion() -> void: 
	
	for btn in button_container.get_children(): 
		if btn is ProjectButton: 
			if make_confused: 
				if randi() % 2 == 0: 
					btn.make_confusion()
				else: 
					btn.return_to_original()
			else:
				btn.return_to_original()
				
func on_increment_time(amount:int): 
	var current_day = StatusManager._cur_day
	var current_time = StatusManager._cur_time
	
	for res in social_button_resources: 
		if res.id not in sb_ids: 
			if res.spawn_day == current_day: 
				if res.spawn_time >= current_time: 
					spawn_social_btn(res)
				else: 
					continue
				
	for res in project_resources:
		if res.id not in ids: 
			if res.spawn_day < current_day: 
				spawn_button(res)
			elif res.spawn_day == current_day: 
				if res.spawn_time >= current_time: 
					spawn_button(res)
				else: 
					continue
	
	call_deferred("implement_confusion")
	
	
	for btn in button_container.get_children(): 
		if btn is ProjectButton: 
				
			if btn.prompt_information.deadline_day < StatusManager._cur_day: 
				
				play_crumpling_sound()
				btn.queue_free()
				
			elif btn.prompt_information.deadline_day == StatusManager._cur_day: 
				if btn.prompt_information.deadline_time >= StatusManager._cur_time: 
					play_crumpling_sound()
					btn.queue_free()
					
		if btn is SocialButton: 
			if btn.social_btn_info.spawn_day < StatusManager._cur_day: 
				play_fail_sound()
				btn.despawn_btn()
				
			
				
			
				
func play_crumpling_sound()-> void: 
	if !is_inside_tree(): 
		return 
	sound.stream = GameManager.CRUMPLING_SOUND
	sound.play()
	await sound.finished

func play_fail_sound() -> void: 
	if !is_inside_tree(): 
		return 
	bg_sound
	bg_sound.stream = GameManager.FAIL_SOUND
	bg_sound.play()
	await bg_sound.finished

func spawn_social_btn(res: SocialButtonResource) -> void: 
	var sb: SocialButton = SOCIAL_BUTTON.instantiate()
	sb.social_btn_info = res
	sb_ids.append(res.id)
	sound.stream = GameManager.NOTIF_SOUND
	sound.play()
	button_container.add_child(sb)
	
func spawn_button(res:ProjectButtonResource) -> void: 
	if !is_inside_tree(): 
		return 
	var pb: ProjectButton = PROJECT_BUTTON.instantiate()
	pb.prompt_information = res  # Assuming your button script uses this
	ids.append(res.id)
	if !sound.playing: 
		sound.stream = GameManager.NOTIF_SOUND
		sound.play()
	button_container.add_child(pb)
	

	
