extends Node
enum WorkDay {Monday, Tuesday, Wednesday, Thursday, Friday}
enum StatsType{
	Energy, 
	Confusion, 
	TimeSpent
}
enum CharType{Adam, Jean, Chelsea, None}
enum EventType {TimeEv, ConfEv, EnerEv, None}

const WORK_DAYS: Array[String] = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]
const START_TIME:int = 24

var _cur_day: WorkDay = WorkDay.Monday
var _cur_time: int = 24
var _conf_val: int = 0 
var _energy_val: int = 100
var _total_projects: int = 0
var _completed_projects: int = 0
var _collected_items: Dictionary[CollectibleItem.CollectibleItemType, int]
var _characters_relationships: Dictionary[CharType, int]
var _events_handled_stats: Dictionary[EventType, int]
var _items_gotten: Dictionary[CollectibleItem.CollectibleItemType, int]


func reset_all_global_status()-> void: 
	print("RESET")
	_cur_day = WorkDay.Monday
	_cur_time= 24
	_conf_val= 0 
	_energy_val= 100
	_total_projects= 0
	_completed_projects = 0
	_collected_items.clear()
	_characters_relationships.clear()
	_events_handled_stats.clear()
	_items_gotten.clear()



func get_rel_enum_from_event(event_title: String) -> CharType: 
	if event_title.to_lower().contains("adam"): 
		return CharType.Adam
	elif event_title.to_lower().contains("jean"): 
		return CharType.Jean
	elif event_title.to_lower().contains("chelsea"): 
		return CharType.Chelsea
	else: 
		return CharType.None


func get_ev_enum_from_event(event_title: String) -> EventType: 
	if event_title.to_lower().contains("energy"): 
		return EventType.EnerEv
	elif  event_title.to_lower().contains("confusion"): 
		return EventType.ConfEv
	elif event_title.to_lower().contains("time"):
		return EventType.TimeEv
	else: 
		return EventType.None
		

func add_to_character_relationship(char_name: CharType, amount: int) -> void:
	 
	if !_characters_relationships.has(char_name):
		_characters_relationships[char_name] = clamp(amount, 0, 5)
	else:
		if _characters_relationships[char_name] +amount >= 5 or _characters_relationships[char_name]  +amount < 0: 
			amount = 0
		_characters_relationships[char_name] += clamp(amount, -1, 1) 
	print("relationships", _characters_relationships)

func add_to_events_handled(name: EventType, amount: int) -> void: 
	if !_events_handled_stats.has(name):
		_events_handled_stats[name] = clamp(amount, 0, 5)
	else:
		if _events_handled_stats[name] + amount >= 5 or _events_handled_stats[name] + amount < 0: 
			amount = 0
		_events_handled_stats[name] += clamp(amount, -1, 1) 
	print("relationships", _characters_relationships)
	
	
func get_random_rest_value() -> Dictionary:
	var rest_scenarios = [
		{
			"type": "Bad Sleep",
			"description": "You had a nightmare, it's horrible.",
			StatsType.Energy: 30,
			StatsType.Confusion: 5,
			StatsType.TimeSpent: -2,
			"scene": GameManager.REST_BAD_SLEEP
		},
		{
			"type": "Insomnia",
			"description": "You couldn't sleep at all.",
			StatsType.Energy: 10,
			StatsType.Confusion: 10,
			StatsType.TimeSpent: -1, 
			"scene": GameManager.REST_INSOMNIA
		},
		{
			"type": "Slept OK",
			"description": "It's a normal night.",
			StatsType.Energy:50,
			StatsType.Confusion: -20,
			StatsType.TimeSpent: -2, 
			"scene": GameManager.REST_SLEPT_OK
		},
		{
			"type": "Energized",
			"description": "You woke up refreshed and ready.",
			StatsType.Energy: 80,
			StatsType.Confusion: -50,
			StatsType.TimeSpent: -2, 
			"scene": GameManager.REST_ENERGIZED
		},
		{
			"type": "Overslept",
			"description": "You slept way too long.",
			StatsType.Energy: 100,
			StatsType.Confusion: 10,
			StatsType.TimeSpent: -5, 
			"scene": GameManager.REST_OVERSLEPT
		}
	]
	return rest_scenarios[randi() % rest_scenarios.size()]
	
func get_random_social_value() -> Dictionary:
	var social_scenarios = [
	{
		"type": "Partied Out",
		"description": "You danced all night and forgot the time.",
		StatsType.Energy: -30,
		StatsType.Confusion: -30,
		StatsType.TimeSpent: -6, 
		"scene": GameManager.SOCIALIZE_PARTY_OUT
	},
	{
		"type": "Went Shopping",
		"description": "Retail therapy helped a bit.",
		StatsType.Energy: -5,
		StatsType.Confusion: -80,
		StatsType.TimeSpent: -3, 
		"scene": GameManager.SOCIALIZE_WENT_SHOPPING
	},
	{
		"type": "Deep Talk",
		"description": "You had a meaningful conversation.",
		StatsType.Energy: 20,
		StatsType.Confusion: -15,
		StatsType.TimeSpent: -1, 
		"scene": GameManager.SOCIALIZE_DEEP_TALK
	},
		{
		"type": "Took a break",
		"description": "You had a meaningful conversation.",
		StatsType.Energy: 50,
		StatsType.Confusion: -15,
		StatsType.TimeSpent: -2, 
		"scene": GameManager.SOCIALIZE_TOOK_A_BREAK
	},
	{
		"type": "Awkward Meetup",
		"description": "You met someone you didn’t expect.",
		StatsType.Energy: -10,
		StatsType.Confusion: 5,
		StatsType.TimeSpent: -1, 
		"scene": GameManager.SOCIALIZE_AWKWARD_MEETUP
	}
	]
	return social_scenarios[randi() % social_scenarios.size()]
#apply time dilation later

func set_cur_time(value: int) -> void:
	_cur_time = clamp(value, 0, 24)

func set_conf_val(value: int) -> void:
	_conf_val = clamp(value, 0, 100)

func set_energy_val(value: int) -> void:
	_energy_val = clamp(value, 0, 100)
	
func time_dilation(base_time: int, confusion: int) -> int:
	if base_time > 0:
		base_time = 0

	if confusion >= 80:
		var dilation_factor = 1.0 + (confusion / 80.0)
		var dilated_time = int(floor(base_time * dilation_factor))
		return max(dilated_time, -24)
		
	return max(base_time, -24)
		
func get_date_string(day:WorkDay, time:int) -> String: 
	var ad: String = WorkDay.keys()[day]
	return "%02d:00, %s" %[time,ad]
	
func get_stats_one_line_display(ener_val: int, conf_val: int, time_val:int) -> String:
	return "(ener: %d, conf: %d, time: %d)" % [ener_val, conf_val, time_val]

func add_to_global_collection(item_type: CollectibleItem.CollectibleItemType, amount:int) -> void: 
	if !_collected_items.has(item_type):
		_collected_items[item_type] = clamp(amount, 0, 100)
	else:
		if _collected_items[item_type] + amount  >= 100 or _collected_items[item_type] + amount < 0: 
			amount = 0
		_collected_items[item_type] += clamp(amount, -1, 1) 
	print("collection", _collected_items)
	
func add_to_permanent_global_collection(item_type: CollectibleItem.CollectibleItemType, amount:int) -> void:
	if !_items_gotten.has(item_type):
		_items_gotten[item_type] = clamp(amount, 0, 100)
	else:
		if amount < 1: 
			amount = 0 
		_items_gotten[item_type] += clamp(amount, 0, 1) 
	print("global_collection",_items_gotten)
