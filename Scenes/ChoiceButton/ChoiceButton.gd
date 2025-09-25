extends Button

class_name ChoiceButton
@export var choice_text: String  = "PlacedHolder"
@export var cho_cons: ChoiceConsequence
@export var active: bool = true 
@export var icon_img: Texture2D
@export var is_give_choice: bool = false
@onready var sound: AudioStreamPlayer2D = $Sound

var id: int = 0
var collectible: CollectibleItem.CollectibleItemType = CollectibleItem.CollectibleItemType.StrategicQuality
var amt_col_given = 1
var deadline_day = StatusManager.WorkDay
var dealine_time = 24
var disabled_text:String =  "You could probably find another way"
var is_event: bool = false
var event_type = SocialButton.SocialButtonType.Relationship
var event_name: String = "event name"
var spawn_btn_type: SideBar.SpawnBtnType  = SideBar.SpawnBtnType.ProjectBTN

func set_up_button(nid: int,
 ncollectible:CollectibleItem.CollectibleItemType,  
 ntext: String,
 is_active: bool ,
 conf_val: int, 
 ener_val: int, 
 time_val: int,
amount_col_given:int, 
is_give_choice: bool, 
ico: Texture2D, 
is_event_btn: bool, 
evt_type: SocialButton.SocialButtonType, 
evt_name: String) -> void: 
	
	icon  =ico
	id = nid
	collectible = ncollectible
	text = "%s (ener: %d, conf: %d, time: %d)" % [ntext, ener_val, conf_val, time_val]
	
	disabled = !is_active
	if !is_active: 
		text = disabled_text + " (Needs %dx%s)" % [abs(amt_col_given), CollectibleItem.CollectibleItemType.keys()[collectible]]
	if is_give_choice: 
		if StatusManager._collected_items.has(collectible) and  StatusManager._collected_items[collectible] > 0: 
			disabled = false
			is_active = true
			text = "Use a collectible: {" + CollectibleItem.CollectibleItemType.keys()[collectible] +"} to solve this!" + StatusManager.get_stats_one_line_display(ener_val, conf_val, time_val)
	if is_event_btn: 
		is_event = true 
		event_type =evt_type
		event_name = evt_name
		
	if StatusManager._energy_val + ener_val < 0: 
		disabled = true 
		is_active = false
	
	var ncho_cons: ChoiceConsequence = ChoiceConsequence.new()
	ncho_cons.conf_val = conf_val
	ncho_cons.energy_val = ener_val
	ncho_cons.time_val = time_val
	cho_cons = ncho_cons
	amt_col_given = amount_col_given


func setup_btn_text(txt:String) -> void: 
	text = txt

func increment_dialogic_var(collectible: CollectibleItem.CollectibleItemType, amount: int) -> void: 
	if amount <= 0: 
		return 
	if collectible == CollectibleItem.CollectibleItemType.CharismaticDisruption: 
		Dialogic.VAR.You.traits.charisma += amount
	elif collectible == CollectibleItem.CollectibleItemType.ChaoticPrecision: 
		Dialogic.VAR.You.traits.chaos += amount
	elif collectible == CollectibleItem.CollectibleItemType.RelenlessAutonomy: 
		Dialogic.VAR.You.traits.autonomy += amount 
	elif collectible == CollectibleItem.CollectibleItemType.QuietEmpathy:
		Dialogic.VAR.You.traits.empathy += amount 
	elif collectible == CollectibleItem.CollectibleItemType.StrategicQuality: 
		Dialogic.VAR.You.traits.strategicquality += amount
	elif collectible == CollectibleItem.CollectibleItemType.DecisiveCommunication: 
		Dialogic.VAR.You.traits.decisivecommunication += amount
	elif collectible == CollectibleItem.CollectibleItemType.SystemsThinking: 
		Dialogic.VAR.You.traits.systemsthinking += amount
	elif collectible == CollectibleItem.CollectibleItemType.PatternGenius: 
		Dialogic.VAR.You.traits.patterngenius += amount
	elif collectible == CollectibleItem.CollectibleItemType.ObsessiveMastery: 
		Dialogic.VAR.You.traits.obsessivemastery += amount
		
		
		
		
	

func _on_pressed() -> void:
	
	if !is_event: 
		StatusManager._completed_projects +=1
		Dialogic.VAR.You.completed_proj +=1 
		if Dialogic.VAR.You.completed_proj == 1: 
			Dialogic.start("DoneProject")
			
	
	
	print("Type of Collectible: ", CollectibleItem.CollectibleItemType.keys()[collectible])
	
	if is_event: 
		if event_type == SocialButton.SocialButtonType.Relationship:
			var char: StatusManager.CharType=  StatusManager.get_rel_enum_from_event(event_name) 
			StatusManager.add_to_character_relationship(char, 1)
		elif event_type == SocialButton.SocialButtonType.Event: 
			var evt: StatusManager.EventType = StatusManager.get_ev_enum_from_event(event_name)
			StatusManager.add_to_events_handled(evt, 1)
	
	print("REL", StatusManager._characters_relationships, "EV",  StatusManager._events_handled_stats)
	if is_event: 
		spawn_btn_type = SideBar.SpawnBtnType.SocialBTN
	elif !is_event: 
		spawn_btn_type = SideBar.SpawnBtnType.ProjectBTN
	if is_event: 
		sound.stream = GameManager.APPROVAL_PERSON_SOUND
	else: 
		sound.stream = GameManager.SUCCESS_SOUND
	sound.play()
	StatusManager.add_to_global_collection(collectible, amt_col_given)
	StatusManager.add_to_permanent_global_collection(collectible, amt_col_given)
	increment_dialogic_var(collectible, amt_col_given)
	SignalHub.emit_on_increment_conf_bar(cho_cons.conf_val)
	SignalHub.emit_on_increment_energy_bar(cho_cons.energy_val)
	SignalHub.emit_on_increment_time(cho_cons.time_val)
	SignalHub.emit_on_complete_task(collectible, id, amt_col_given, spawn_btn_type)
	
	
