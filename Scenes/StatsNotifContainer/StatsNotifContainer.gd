extends VBoxContainer

class_name StatsNotifContainer

const STATS_NOTIF = preload("res://Scenes/StatsNotif/StatsNotif.tscn")





func _enter_tree() -> void:
	SignalHub.on_increment_conf_bar.connect(on_increment_conf_bar)
	SignalHub.on_increment_energy_bar.connect(on_increment_energy_bar)
	SignalHub.on_increment_time.connect(on_increment_time)
	Dialogic.signal_event.connect(on_dialogic_signal)
	
func _ready() -> void:
	pass


func on_dialogic_signal(arg: Dictionary): 
	var conf_var :int = arg.get("conf_val", 0)
	var ener_var: int = arg.get("ener_val", 0)
	var time_var: int = arg.get("time_val", 0)
	#var adam_affection: int = arg.get("adam_affection", 0)
	
	on_increment_conf_bar(conf_var)
	on_increment_energy_bar(ener_var)
	on_increment_time(time_var)
	#instantiate_affection("Adam", adam_affection)
	#instantiate_affection("Chelsea", adam_affection)
	#instantiate_affection("Jean", adam_affection)
	

func instantiate_affection(name: String, amount: int) -> void: 
	var nsn: StatsNotif = STATS_NOTIF.instantiate()
	if name == "Adam": 
		Dialogic.VAR.Chars.Adam.affection += amount
	elif name == "Chelsea": 
		Dialogic.VAR.Chars.Chelsea.affection += amount
	elif name == "Jean": 
		Dialogic.VAR.Chars.Jean.affection += amount
	add_child_pop(nsn)
	nsn.setup_notif(name, amount, "⚡")
	
	
func  on_increment_energy_bar(amount: int): 
	var nsn: StatsNotif = STATS_NOTIF.instantiate()
	add_child_pop(nsn)
	nsn.setup_notif("Energy", amount, "⚡")
	
	

func add_child_pop(n: Node) -> void: 
	if !is_inside_tree(): 
		return 
	add_child(n)
	await get_tree().create_timer(0.5).timeout
	if n: 
		n.queue_free()
	
func on_increment_conf_bar(amount:int): 
	var nsn: StatsNotif = STATS_NOTIF.instantiate()
	add_child_pop(nsn)
	nsn.setup_notif("Confusion", amount, "😵")
	
	
	
func  on_increment_time(amount:int): 
	
	var nsn: StatsNotif = STATS_NOTIF.instantiate()
	add_child_pop(nsn)
	nsn.setup_notif("Time", amount, "⌚")
	
	
