extends VBoxContainer
class_name StatusBar
@export var label_name: String = "Placeholder"
@export var fill_color: Color = Color(0.0, 0.9, 0.95)
@export var bg_color: Color =  Color(0.0, 0.4, 0.4)


@onready var label: Label = $Label
@onready var progress_bar: ProgressBar = $ProgressBar

func _ready() -> void:
	setup()
	
func setup() -> void: 
	label.text = label_name
	var fill_style = StyleBoxFlat.new()
	fill_style.bg_color = fill_color
	var bg_style = StyleBoxFlat.new()
	bg_style.bg_color = bg_color
	progress_bar.add_theme_stylebox_override("fill", fill_style)
	progress_bar.add_theme_stylebox_override("background", bg_style)
	
func change_progress(amount: int) -> void: 
	progress_bar.value = amount

func reset_progress() -> void: 
	progress_bar.value = 0 
	
