extends Control
class_name SceneGUI
@onready var title: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer/Title
@onready var description: RichTextLabel = $MarginContainer/VBoxContainer/Description
@onready var value_label: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer/ValueLabel
@onready var scene_box: TextureRect = $MarginContainer/VBoxContainer/SceneBox

var _dilated_label = ""
func set_sceneGUI(event_title: String, desc: String, energy: int, time: int, conf: int, scene: Texture2D) -> void: 
	scene_box.texture = scene
	title.text = event_title
	if StatusManager._conf_val > 60: 
		
		_dilated_label = "...but something seems off with the time...?(Time dilated due to confusion)"
		print("conf value:", StatusManager._conf_val)
	else: 
		_dilated_label = ""
	description.text = desc + _dilated_label
	
	value_label.text = StatusManager.get_stats_one_line_display(energy, conf, time) 
	


func _on_go_back_pressed() -> void:
	hide()
