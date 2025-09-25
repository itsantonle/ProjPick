extends Control
class_name Main

@onready var background: TextureRect = $Background
@onready var side_bar: SideBar = $SideBar

@onready var collection_prompt: MarginContainer = $CollectionPrompt
@onready var project_prompt: ProjectPrompt = $ProjectPrompt
@onready var task_list_prompt: TaskListPrompt = $TaskListPrompt

@onready var scene_gui: SceneGUI= $SceneGUI
@onready var pop_up_gui: PopUp = $PopUp
@onready var social_prompt: SocialPrompt = $SocialPrompt
@onready var pop_up_timer: Timer = $PopUpTimer
@onready var progress_day: ProgressDay = $ProgressDay
@onready var stats_notif_container: StatsNotifContainer = $StatsNotifContainer


@export var popup_time: float = 1.5
@onready var conf_filter: ColorRect = $ConfFilter
@onready var confused_filter_label: Label = $ConfusedFilterLabel


@onready var action_buttons: MarginContainer = $ActionButtons
@onready var rest: ActionBtn= $ActionButtons/HBoxContainer/Rest
@onready var collection: ActionBtn = $ActionButtons/HBoxContainer/Collection
@onready var socialize: ActionBtn = $ActionButtons/HBoxContainer/Socialize
@onready var task_list: ActionBtn = $ActionButtons/HBoxContainer/TaskList
@onready var skip: ActionBtn = $ActionButtons/HBoxContainer/Skip


func are_prompts_showing() -> bool: 
	return collection_prompt.is_visible_in_tree() or \
	project_prompt.is_visible_in_tree() or \
	scene_gui.is_visible_in_tree() or \
	task_list_prompt.is_visible_in_tree() or \
	social_prompt.is_visible_in_tree()

func _ready() -> void:
	play_dialogic_timeline("Start")
	#pass
	
func play_dialogic_timeline(tl_name: String) -> void:
	if Dialogic.current_timeline: 
		Dialogic.end_timeline()
		print("Ended running timeline")
	Dialogic.start(tl_name)
	
	
func _enter_tree() -> void:
	SignalHub.on_show_prompt_info.connect(on_show_prompt_info)
	SignalHub.on_social_btn_pressed.connect(on_social_btn_pressed)
	SignalHub.on_complete_task.connect(on_complete_task)
	SignalHub.on_increment_conf_bar.connect(on_increment_conf_bar)
	SignalHub.on_next_day.connect(on_next_day)
	Dialogic.signal_event.connect(on_dialogic_signal)
	Dialogic.timeline_ended.connect(on_dialogic_timeline_end)
	Dialogic.timeline_started.connect(on_dialogic_timeline_start)

func _exit_tree() -> void:
	SignalHub.on_show_prompt_info.disconnect(on_show_prompt_info)
	SignalHub.on_social_btn_pressed.disconnect(on_social_btn_pressed)
	SignalHub.on_complete_task.disconnect(on_complete_task)
	SignalHub.on_increment_conf_bar.disconnect(on_increment_conf_bar)
	SignalHub.on_next_day.disconnect(on_next_day)
	Dialogic.signal_event.disconnect(on_dialogic_signal)
	Dialogic.timeline_ended.disconnect(on_dialogic_timeline_end)
	Dialogic.timeline_started.disconnect(on_dialogic_timeline_start)
	
func on_dialogic_timeline_start()-> void: 
	show_ui(false)
	
func on_dialogic_timeline_end()-> void: 
	show_ui(true)
	change_bg("main")
	
func on_dialogic_signal(arg: Dictionary): 
	var bg_name :String = arg.get("bg", "")
	if bg_name == "": 
		return 
	change_bg(bg_name)
	
	
	
func show_ui(toggle: bool) -> void: 
	if !is_inside_tree(): 
		return
		
	if toggle: 
		side_bar.show()
		action_buttons.show()
	else: 
		side_bar.hide()
		action_buttons.hide()
	
func change_bg(bg_name:String) -> void: 
	if !is_inside_tree(): 
		return 
	match bg_name: 
		"main": 
			background.texture = GameManager.MAIN_BG
		"meetingroom": 
			background.texture = GameManager.MEETING_ROOM_BG
		"office": 
			background.texture = GameManager.OFFICES_BG
		"grocery":
			background.texture = GameManager.GROCERY_BG
		"cafe": 
			background.texture = GameManager.CAFE_BG
		"town": 
			background.texture = GameManager.TOWN_BG
		_: 
			background.texture = GameManager.MAIN_BG

func on_next_day(day: StatusManager.WorkDay) -> void: 
	progress_day.play_animation()
	
	
func on_increment_conf_bar(amount: int):
	
	var tween := create_tween()
	var target_node := conf_filter 

	if StatusManager._conf_val + amount >= 80:
		tween.tween_property(
		target_node, "modulate",
		Color(1, 1, 1, 1), 
		0.5
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		confused_filter_label.show()
	else:
		tween.tween_property(
		target_node, "modulate",
		Color(1, 1, 1, 0), 
		0.5
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
		confused_filter_label.hide()
	

func return_dialogic_social_name(id: int) -> String: 
	match id: 
		2: 
			return "MeetingAdam"
		3: 
			return "MeetingJean"
		4: 
			return "JeansTroubles"
		5: 
			return "MeetingChelsea"
		9: 
			return "JeanProposesAPlan"
		10: 
			return "ChelseasPride"
		11: 
			return "AdamsIntimidation"
		14: 
			return "TeamBuildingWithJean"
		15: 
			return "ChelseaFightsAndRuns"
		17: 
			return "JeansRevolution"
		19: 
			return "ChelseaIsFound"
		20:
			return "ComplicatedAdam"
		22: 
			return "ChelseaComesBack"
		23: 
			return "AdamsAcknowlegement"
		_: 
			return ""
	
			
			
func on_complete_task(item: CollectibleItem.CollectibleItemType, task_id: int, amount:int, btn: SideBar.SpawnBtnType):
	if !is_inside_tree(): 
		return
	
	pop_up_gui.setup_col_popup(amount, item)
	show_popup(pop_up_gui)
	
	if btn == SideBar.SpawnBtnType.SocialBTN: 
		print("SOCIAL BTN ID", task_id)
		var dialogic_scene_name: String = return_dialogic_social_name(task_id)
		if dialogic_scene_name != "": 
			play_dialogic_timeline(dialogic_scene_name)
	
	
	if ! get_tree().get_nodes_in_group(ProjectButton.PROJECTBTNGROUP) and ! get_tree().get_nodes_in_group(SocialButton.GROUP): return
	for node in get_tree().get_nodes_in_group(ProjectButton.PROJECTBTNGROUP): 
		if node is ProjectButton and node.prompt_information.id == task_id:  
			if btn == SideBar.SpawnBtnType.ProjectBTN: 
				project_prompt.hide()
				node.queue_free()
	
	for node in get_tree().get_nodes_in_group(SocialButton.GROUP): 
		if node is SocialButton and node.social_btn_info.id == task_id: 
			if btn == SideBar.SpawnBtnType.SocialBTN: 
				social_prompt.hide()
				node.queue_free()
			
				
	#create manager for this 
	#await get_tree().create_timer(1).timeout
	#Dialogic.start("DoneProject")
	# dialogic.signal_event.connect(), takes the parament arguement which is the name of signal

				
	
			

func on_show_prompt_info(prompt_info: ProjectButtonResource):
	if !is_inside_tree():
		return
	if are_prompts_showing(): 
		return 
	project_prompt.setup_project_prompt(prompt_info)
	project_prompt.show()

func on_social_btn_pressed(soc_info: SocialButtonResource) -> void: 
	if are_prompts_showing(): 
		return 
	social_prompt.setup_prompt(soc_info)
	social_prompt.show()
	
#func _unhandled_input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_down"): 
		##SignalHub.emit_on_increment_energy_bar(-10)
		##SignalHub.emit_on_increment_conf_bar(-10)
		#pass
		#
	#elif event.is_action_pressed("ui_up"): 
		#SignalHub.emit_on_increment_conf_bar(10)
		


func _on_rest_pressed() -> void:
	if !get_tree(): 
		return
	rest.play_sound(GameManager.POSITIVE_CLICK)
	if are_prompts_showing(): 
		rest.play_sound(GameManager.NEGATIVE_CLICK)
		return
	var rand_rest_scene: Dictionary = StatusManager.get_random_rest_value()
	scene_gui.set_sceneGUI(rand_rest_scene["type"],
	 rand_rest_scene["description"],
	rand_rest_scene[StatusManager.StatsType.Energy],
	rand_rest_scene[StatusManager.StatsType.TimeSpent], 
	rand_rest_scene[StatusManager.StatsType.Confusion], 
	rand_rest_scene["scene"] )
	show_popup(scene_gui)
	SignalHub.emit_on_increment_energy_bar(rand_rest_scene[StatusManager.StatsType.Energy])
	SignalHub.emit_on_increment_time(rand_rest_scene[StatusManager.StatsType.TimeSpent])
	SignalHub.emit_on_increment_conf_bar(rand_rest_scene[StatusManager.StatsType.Confusion])
	
	


func _on_socialize_pressed() -> void:
	if !get_tree(): 
		return
	socialize.play_sound(GameManager.POSITIVE_CLICK)
	if are_prompts_showing(): 
		socialize.play_sound(GameManager.NEGATIVE_CLICK)
		return 
	var rand_social_scene: Dictionary = StatusManager.get_random_social_value()
	scene_gui.set_sceneGUI(rand_social_scene["type"], 
	rand_social_scene["description"],
	rand_social_scene[StatusManager.StatsType.Energy],
	rand_social_scene[StatusManager.StatsType.TimeSpent],
	rand_social_scene[StatusManager.StatsType.Confusion], 
	rand_social_scene["scene"]
	)
	show_popup(scene_gui)
	SignalHub.emit_on_increment_energy_bar(rand_social_scene[StatusManager.StatsType.Energy])
	SignalHub.emit_on_increment_time(rand_social_scene[StatusManager.StatsType.TimeSpent])
	SignalHub.emit_on_increment_conf_bar(rand_social_scene[StatusManager.StatsType.Confusion])


func show_popup(n:Node)-> void: 
	if !get_tree(): 
		return
	n.show()
	pop_up_timer.start()
	await pop_up_timer.timeout
	n.hide()
	



func _on_collection_pressed() -> void:
	if !get_tree(): 
		return
	if are_prompts_showing(): 
		collection.play_sound(GameManager.NEGATIVE_CLICK)
		return 
	collection.play_sound(GameManager.POSITIVE_CLICK)
	collection_prompt.show()





func _on_task_list_pressed() -> void:
	if !get_tree(): 
		return
	if are_prompts_showing(): 
		collection.play_sound(GameManager.NEGATIVE_CLICK)
		return 
	
	task_list.play_sound(GameManager.POSITIVE_CLICK)
	task_list_prompt.set_up_task_prompt()
	task_list_prompt.show()


func _on_skip_pressed() -> void:
	if !is_inside_tree(): 
		return 
	if are_prompts_showing(): 
		skip.play_sound(GameManager.NEGATIVE_CLICK)
		return 
	skip.play_sound(GameManager.POSITIVE_CLICK)
	print('decrement')
	SignalHub.emit_on_increment_time(-1)
