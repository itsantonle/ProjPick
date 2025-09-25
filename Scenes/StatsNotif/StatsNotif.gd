extends HBoxContainer

class_name StatsNotif

@export var attribute: String = "attribute/Char"
@export var amount: int = 0 
@export var emoji: String = "😵"

@onready var amountlabel: Label = $amountlabel
@onready var emojilabel: Label = $emojilabel
@onready var attrlabel: Label = $attrlabel



func _ready() -> void:
	#amountlabel.text = "dfsdf"
	pass

func setup_notif(attr: String, amt: int, emji: String) -> void: 
	if !is_inside_tree(): 
		return
	if !amountlabel or !emojilabel or !attrlabel: 
		return 
		
	var amt_string = ""
	
	if amt > 0: 
		amt_string  = "+"
	elif amt < 0: 
		amt_string = ""
	else: 
		queue_free()
		
	
	amountlabel.text = "%s%d" %[amt_string, amt]
	emojilabel.text = emji
	attrlabel.text = attr
	
		
