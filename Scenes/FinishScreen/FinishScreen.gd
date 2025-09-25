extends Control

enum SceneBoxType {
	CompletedProjects, 
	FavoriteCollectible, 
	HandledDisasters, 
	HandleSocials, 
	StoryScenes
}

var current_scene: int = 0
var cur_story_scene: int = 0 
var most_collected_colletible_key: int = 0 
var most_collected_value: int = 0 
var most_handled_event_key: int = 0 
var most_handled_event_value: int = 0 

var scenebox_item: Dictionary[SceneBoxType,SceneBoxArrayResource] = {
}
var scenebox_array: Array[SceneBoxResource]
var scenebox_size = SceneBoxType.size()
@onready var scenebox: TextureRect = $MarginContainer/VBoxContainer2/StoryBox/Scenebox
@onready var scene_description: RichTextLabel = $MarginContainer/VBoxContainer2/SceneDescription
@onready var back: ActionBtn = $MarginContainer/VBoxContainer2/VBoxContainer/HBoxContainer/Back
@onready var retry: ActionBtn = $MarginContainer/VBoxContainer2/VBoxContainer/HBoxContainer/Retry
@onready var home: ActionBtn = $MarginContainer/VBoxContainer2/VBoxContainer/HBoxContainer/Home
@onready var next: ActionBtn = $MarginContainer/VBoxContainer2/VBoxContainer/HBoxContainer/Next



func _ready() -> void:
	add_basic()
	add_more()
	get_cur_scene(current_scene)
	
	
func get_cur_scene(cur_scene:int) -> void: 
	if cur_scene > scenebox_array.size() - 1: 
		return
	scenebox.texture = scenebox_array[cur_scene].scene_texture
	scene_description.text = scenebox_array[cur_scene].scene_desc
	
func create_new_scene(scene_text: Texture2D, desc: String ) -> void: 
	var ns: SceneBoxResource = SceneBoxResource.new()
	ns.scene_texture = scene_text
	ns.scene_desc = desc
	scenebox_array.append(ns)


func add_basic() -> void: 
	add_completed_projects_scene()
	add_collectibles_scene()
	add_disaster_scene()
	add_highest_affection_scene()
	
func add_more() -> void: 
	add_Adam_is_impressed_scene()
	add_Jean_speaks_up_scene()
	add_Jean_quits_job_scene()
	add_Chelsea_rivarly_scene()
	add_Chelsea_ratted_scene()
	add_ask_for_a_raise()
	add_ask_for_snacks()
	add_team_lunch_scene()
	add_asked_about_adam_life()
	add_weekend_date_scene()
	
func add_completed_projects_scene() -> void: 
	create_new_scene(GameManager.PROJ_BTN_TEXT_WHITE,get_completed_projects())
	
func add_collectibles_scene() -> void: 
	if !StatusManager._items_gotten: 
		return 
	if StatusManager._items_gotten:
		for key in StatusManager._items_gotten.keys(): 
			if StatusManager._items_gotten[key] > most_collected_value: 
				most_collected_colletible_key = key
				most_collected_value = StatusManager._items_gotten[key] 
		var collectible_texture = CollectionHandler.get_collectible_texture(most_collected_colletible_key)
		var colletible_info = CollectionHandler.get_collectible_info(most_collected_colletible_key)
		var ns_text = "You frequently gravitate to the %s trait and have collected %d. It tells you that...\n%s" % [CollectibleItem.CollectibleItemType.keys()[most_collected_colletible_key],most_collected_value, colletible_info.description]
		create_new_scene(collectible_texture, ns_text )

func add_disaster_scene() -> void: 
	if !StatusManager._events_handled_stats:
		return
	for key in StatusManager._events_handled_stats.keys(): 
		if StatusManager._events_handled_stats[key] > most_handled_event_value: 
			most_handled_event_key = key
			most_handled_event_value =  StatusManager._events_handled_stats[key]
	var event_texture = GameManager.get_occ_ev_texture(most_handled_event_key)
	var evt_text = "You have handled some Disaster Events, mainly of %s type, which you've resolved %d times!" % [StatusManager.EventType.keys()[most_handled_event_key], most_handled_event_value]
	create_new_scene(event_texture, evt_text)

func add_highest_affection_scene() -> void: 
	var chelsea_affection = Dialogic.VAR.Chars.Chelsea.affection
	var adam_affection = Dialogic.VAR.Chars.Adam.affection 
	var jean_affection = Dialogic.VAR.Chars.Jean.affection
	var scene_texture: Texture2D
	if chelsea_affection == 0 and jean_affection == 0 and adam_affection == 0: 
		return 
	var scene_str = "You were most amiable towards... "
	var highest_rel = max(chelsea_affection, adam_affection, jean_affection)
	if highest_rel == chelsea_affection: 
		scene_str += " Chelsea... Who's smug, arrogant, but also very talented. She's got a grind mindset of a train. Though, sometimes she's hard to handle, you've got no problem getting along with her."
		scene_texture = GameManager.get_rel_ev_texture(StatusManager.CharType.Chelsea)
	elif  highest_rel == adam_affection: 
		scene_str += " Adam... You're a certified 'impress the right people' kinda guy. He's sharp, strict, the type of guy you won't see smiling unless necessary. But apparently, you've got no problem stepping up to his challenges."
		scene_texture = GameManager.get_rel_ev_texture(StatusManager.CharType.Adam)
	else: 
		scene_str += "Jean... The softspoken developer with the weirdest imposter syndrome. You think everyone in the office has their ticks. Maybe helping her 'speak out' more was just part of your job, but coaxing her out of her shell was all you."
		scene_texture = GameManager.get_rel_ev_texture(StatusManager.CharType.Jean)
	if !scene_texture: 
		return 
	create_new_scene(scene_texture, scene_str)


#EXTRA SCENES
func add_weekend_date_scene() -> void: 
	var adam_we = Dialogic.VAR.Chars.Adam.is_weekend_date
	var chelsea_we = Dialogic.VAR.Chars.Chelsea.is_weekend_date
	var jean_we = Dialogic.VAR.Chars.Jean.is_weekend_date
	var scene_text: Texture2D
	var scene_2_text: Texture2D
	var str_text: String = "You spent your weekend with..."
	var str_text_2: String = ""
	if !adam_we and !chelsea_we and !jean_we: 
		return 
	if adam_we: 
		str_text += "Adam. You convinced Adam to take you out, maybe through getting close or impressing him. Eating a dinner while he scrutinizes you should make you bolt, but you somehow worked through it and stayed alive. "
		str_text_2 = "The view is great. You spend some time knowing about Adam. He's a hard worker and come from generational wealth. With your infamous charisma and quick thinking skills, he sees you as a valuable asset and maybe... more. Maybe your views do align in the very end."
		scene_text = GameManager.ADAM_WE_1
		scene_2_text = GameManager.ADAM_WE_2
		
	elif jean_we: 
		str_text += "Jean. You've convinced Jean to 'lay back' and party. She's laughing and having fun for once."
		str_text_2 = "Like an introvert glued to their chosen extrovert she doesn't leave your side the whole time you're partying. Your support really did bring this hidden side of her out by being patient and displaying heroic amounts of empathy. "
		scene_text = GameManager.JEAN_WE_1
		scene_2_text = GameManager.JEAN_WE_2_
	elif  chelsea_we: 
		str_text += "Chelsea. You attend her 'gig' which just turned out to be an art thing. You're shocked when you find out Chelsea has been painting over vandalism."
		str_text_2 = "She has different sides to her, definitely arrogant and maybe annoying, but she's talented, young and smart. Your chaotic views about life allow you to see through that and bond with Chelsea on a level not all people can."
		scene_text = GameManager.CHELSEA_WE_1
		scene_2_text = GameManager.CHELSEA_WE_2
		
	create_new_scene(scene_text, str_text)
	create_new_scene(scene_2_text, str_text_2)
	
func add_Jean_quits_job_scene() -> void: 
	var txt: String = "Jean quits her job. Maybe she finally listened to you or you're just one persistent guy! She's probably in good hands now- but she did say she really loved this job. You hope you made the right decision."
	if Dialogic.VAR.Chars.Jean.quit_job: 
		create_new_scene(GameManager.FIN_JEAN_QUITS_JOB, txt)
	
func add_Jean_speaks_up_scene() -> void: 
	var txt = "You've told Jean that silence isn't the answer and that she should speak her mind. Clearly she's taking it into account more as she's more active in the meetings now."
	if Dialogic.VAR.Chars.Jean.told_silence_not_answer: 
		create_new_scene(GameManager.FIN_JIN_TOLD_SIENCE_NOT_ANSWER, txt)
	
func  add_Chelsea_rivarly_scene() -> void: 
	var txt = "Chelsea and you have a really tough ongoing rivalry. Does it make the workplace fun? Maybe not but it does keep Chelsea in the office."
	if Dialogic.VAR.Chars.Chelsea.consider_as_rival: 
		create_new_scene(GameManager.FIN_CHELSEA_RIVALRY,txt)
	
func add_Chelsea_ratted_scene() -> void: 
	var txt = "You have this strong tendency to rat Chelsea out to Adam whenver she so much shows resistance. She definitely hates you for it. A lot of people in the workforce also hate you for it, but it works and it gets the results."
	if Dialogic.VAR.Chars.Chelsea.ratted_to_adam_times >= 2: 
		create_new_scene(GameManager.FIN_CHELSEA_RATTED_OUT, txt)
	
func add_Adam_is_impressed_scene() -> void: 
	var txt = "You've impressed Adam by being really consistent and efficient with doing projects. So much he asks you to give debriefs now. It's both a curse and a blessing."
	if Dialogic.VAR.Chars.Adam.is_impressed >= 1: 
		create_new_scene(GameManager.FIN_ADAM_IMPRESSED, txt)

func add_team_lunch_scene() -> void: 
	var txt = "You asked Adam for a team lunch.. well. It's kind of awkward, everyone is seated in front of each other. It's like a forced hiking trip. The whole time everyone is avoiding staring at Adam but you don't seem to realize that. "
	if Dialogic.VAR.Chars.Adam.askedforteamlunch: 
		create_new_scene(GameManager.FIN_TEAM_LUNCH, txt)
	
func add_asked_about_adam_life() -> void: 
	var txt = "You asked Adam about his life...or his job. He didn't want to fill you out on the details so he sent you a hard_press on an 'autobiography' he worked on. Reading about it, it's a compilation of things you'd find about him online."
	if Dialogic.VAR.Chars.Adam.askedaboutlife: 
		create_new_scene(GameManager.FIN_ASKED_ABOUT_ADAM_LIFE, txt)

func add_ask_for_a_raise() -> void: 
	var txt = "You asked for a raise. Typical. The next thing you know you're being handed the position of someone else. Well at least you aren't one of the lay offs."
	if Dialogic.VAR.Chars.Adam.asked_for_a_raise: 
		create_new_scene(GameManager.FIN_ASKED_FOR_A_RAISE, txt)

func add_ask_for_snacks() -> void: 
	var txt = "You asked for snacks. Adam said he was indeed going to send you something. And he does...before you leave the office you get a supply box full of office snacks."
	if Dialogic.VAR.Chars.Adam.askedforsnacks: 
		create_new_scene(GameManager.FIN_ASKED_FOR_SNACKS, txt)
		
func setup_scenebox_scene() -> void: 
	var comp_proj_scene: SceneBoxResource = SceneBoxResource.new()
	comp_proj_scene.scene_texture = GameManager.PROJ_BTN_TEXT_WHITE
	comp_proj_scene.scene_desc = get_completed_projects()
	var comp_proj_scene_array: SceneBoxArrayResource = SceneBoxArrayResource.new()
	comp_proj_scene_array.sceneboxes.append(comp_proj_scene)
	scenebox_item[SceneBoxType.CompletedProjects] = comp_proj_scene_array
	
	if StatusManager._items_gotten:
		for key in StatusManager._items_gotten.keys(): 
			if StatusManager._items_gotten[key] > most_collected_colletible_key: 
				most_collected_colletible_key = key
				most_collected_value = StatusManager._items_gotten[key] 
		
		var collectible_texture = CollectionHandler.get_collectible_texture(most_collected_colletible_key)
		var colletible_info = CollectionHandler.get_collectible_info(most_collected_colletible_key)
		
		var fav_col_scene: SceneBoxResource = SceneBoxResource.new()
		fav_col_scene.scene_texture = collectible_texture
		fav_col_scene.scene_desc = "You frequently gravitate to the %s trait. It tells you that...\n%s" % [CollectibleItem.CollectibleItemType.keys()[most_collected_colletible_key], colletible_info.description]
		var fav_col_scene_array: SceneBoxArrayResource = SceneBoxArrayResource.new()
		fav_col_scene_array.sceneboxes.append(fav_col_scene)
		scenebox_item[SceneBoxType.FavoriteCollectible] = fav_col_scene_array
		

#func get_current_scene(cur_scene: int) -> void: 
	#if !scenebox_item.has(cur_scene): 
		#return 
	#match cur_scene: 
		#0: 
			#scenebox.texture = scenebox_item[SceneBoxType.CompletedProjects].sceneboxes[0].scene_texture
			#scene_description.text = scenebox_item[SceneBoxType.CompletedProjects].sceneboxes[0].scene_desc
		#1: 
			#if scenebox_item[SceneBoxType.FavoriteCollectible]:
				#scenebox.texture = scenebox_item[SceneBoxType.FavoriteCollectible].sceneboxes[0].scene_texture
				#scene_description.text = scenebox_item[SceneBoxType.FavoriteCollectible].sceneboxes[0].scene_desc
		#4: 
			#pass
			
func go_to_next_scene() -> void: 
	next.play_sound(GameManager.POSITIVE_CLICK)
	var cur_scene = (current_scene + 1) % scenebox_array.size()
	current_scene = cur_scene
	print(cur_scene)
	get_cur_scene(cur_scene)

func back_to_last_scene() -> void:
	next.play_sound(GameManager.POSITIVE_CLICK) 
	var cur_scene = (current_scene - 1 + scenebox_array.size()) % scenebox_array.size()
	current_scene = cur_scene
	print(cur_scene)
	get_cur_scene(cur_scene)
		
func get_completed_projects() -> String: 
	var base_string = "You completed %d projects out of %d!" % [Dialogic.VAR.You.completed_proj, StatusManager._total_projects]
	
	if Dialogic.VAR.You.completed_proj == StatusManager._total_projects: 
		base_string += " You did everything. Literally. That's admirable." 
	elif Dialogic.VAR.You.completed_proj < 39: 
		base_string += " You've pretty much done your job right."
	else: 
		base_string += "Good job! You're really getting good at this." 
		
	return base_string
	


func _on_back_pressed() -> void:
	
	back_to_last_scene()


func _on_next_pressed() -> void:
	go_to_next_scene()


func _on_retry_pressed() -> void:
	retry.play_sound(GameManager.POSITIVE_CLICK)
	StatusManager.reset_all_global_status()
	Dialogic.VAR.reset()
	GameManager.load_main_screen()


func _on_home_pressed() -> void:
	retry.play_sound(GameManager.POSITIVE_CLICK)
	StatusManager.reset_all_global_status()
	Dialogic.VAR.reset()
	GameManager.load_title_screen()
