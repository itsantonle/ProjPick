extends MarginContainer
class_name StatusDisplay





@onready var time_label: RichTextLabel = $VBoxContainer/Time
@onready var confusion_bar: StatusBar = $VBoxContainer/ConfusionBar
@onready var energy_bar: StatusBar = $VBoxContainer/EnergyBar
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var proj_label: RichTextLabel = $VBoxContainer/ProjLabel
@onready var display_sound: AudioStreamPlayer2D = $DisplaySound


func _enter_tree() -> void:
	SignalHub.on_increment_conf_bar.connect(on_increment_conf_bar)
	SignalHub.on_increment_energy_bar.connect(on_increment_energy_bar)
	SignalHub.on_increment_time.connect(on_increment_time)
	Dialogic.signal_event.connect(on_dialogic_signal)

func _exit_tree() -> void:
	SignalHub.on_increment_conf_bar.disconnect(on_increment_conf_bar)
	SignalHub.on_increment_energy_bar.disconnect(on_increment_energy_bar)
	SignalHub.on_increment_time.disconnect(on_increment_time)
	Dialogic.signal_event.disconnect(on_dialogic_signal)
	
func _ready() -> void: 
	load_sm_data()
	Dialogic.VAR.You.confusion = StatusManager._conf_val
	Dialogic.VAR.You.energy = StatusManager._energy_val
	Dialogic.VAR.You.time = StatusManager._cur_time

func on_dialogic_signal(arg: Dictionary): 
	var conf_var :int = arg.get("conf_val", 0)
	var ener_var: int = arg.get("ener_val", 0)
	var time_var: int = arg.get("time_val", 0)
	
	on_increment_conf_bar(conf_var)
	on_increment_energy_bar(ener_var)
	on_increment_time(time_var)
	
	
	#if arg == DIALOGIC_INCCONF:  
		#on_increment_conf_bar(5)
	#elif arg == DIALOGIC_DECCONF: 
		#on_increment_conf_bar(-5)
		

func load_sm_data() -> void: 
	time_label.text = StatusManager.get_date_string(StatusManager._cur_day, StatusManager._cur_time)
	energy_bar.change_progress(StatusManager._energy_val)
	confusion_bar.change_progress(StatusManager._conf_val)
	proj_label.text = "Completed: %d " %[StatusManager._completed_projects]

func play_sound (sound: AudioStream) -> void: 
	if !is_inside_tree(): 
		return 
	display_sound.stream =sound
	display_sound.play()
	
func reset_data()-> void:
	StatusManager._cur_day = StatusManager.WorkDay.Monday
	StatusManager._cur_time= StatusManager.START_TIME
	StatusManager._energy_val = 100
	StatusManager._conf_val = 0
	load_sm_data()
	
func on_increment_conf_bar(amount:int) -> void: 
	
	if amount > 0: 
		play_sound(GameManager.BAR_DECREASE_AMP)
	elif amount < 0: 
		play_sound(GameManager.BAR_INCREASE)
	print("Conf val before add: ", StatusManager._conf_val )
	StatusManager.set_conf_val(StatusManager._conf_val + amount)
	
	print("Conf val after add: ", StatusManager._conf_val )
	Dialogic.VAR.You.confusion = StatusManager._conf_val
	confusion_bar.change_progress(StatusManager._conf_val)
	
func on_increment_energy_bar(amount:int) -> void: 
	if amount < 0: 
		play_sound(GameManager.BAR_DECREASE_AMP)
	elif amount > 0: 
		play_sound(GameManager.BAR_INCREASE)
	StatusManager.set_energy_val(StatusManager._energy_val +amount)
	Dialogic.VAR.You.energy = StatusManager._energy_val
	energy_bar.change_progress(StatusManager._energy_val)

func on_increment_time(amount: int) -> void: 
	#print('Time amount', amount)
	if amount < 0: 
		play_sound(GameManager.CLOCK_TICK)
	var dilated_time = StatusManager.time_dilation(amount, StatusManager._conf_val)
	StatusManager.set_cur_time(StatusManager._cur_time + dilated_time)
	Dialogic.VAR.You.time = StatusManager._cur_time
	time_label.text = StatusManager.get_date_string(StatusManager._cur_day, StatusManager._cur_time)
	proj_label.text = "Completed: %d " %[StatusManager._completed_projects]
	go_to_next_day()


func go_to_next_day() -> void: 
	if StatusManager._cur_time <= 0: 
		if StatusManager._cur_day == StatusManager.WorkDay.Friday:
			print("WEEK FINISHED")
			GameManager.load_finish_screen()
		var nd= (StatusManager._cur_day + 1) % StatusManager.WorkDay.size()
		StatusManager._cur_day = nd
		StatusManager._cur_time = StatusManager.START_TIME
		SignalHub.emit_on_next_day(nd)
		time_label.text = StatusManager.get_date_string(StatusManager._cur_day, StatusManager.START_TIME)
