extends Control
class_name TitleScreen
@onready var credits_window: ColorRect = $CreditsWindow
@onready var instructions_window: ColorRect = $InstructionsWindow
@onready var sound: AudioStreamPlayer = $Sound
@onready var play_btn: ActionBtn = $MarginContainer/VBoxContainer/PlayBtn
@onready var credits: ActionBtn = $MarginContainer/VBoxContainer/Credits
@onready var how_to_play: ActionBtn = $MarginContainer/VBoxContainer/HowToPlay


func are_prompts_showing() -> bool: 
	if credits_window.is_visible_in_tree() or instructions_window.is_visible_in_tree(): 
		play_btn.play_sound(GameManager.NEGATIVE_CLICK)
		return true 
	else: 
		return false 
		
func _on_play_btn_pressed() -> void:
	#might remove this in the future eto allow users to come back to menu
	#StatusManager.reset_all_global_status()
	#Dialogic.VAR.reset()
	
	if are_prompts_showing(): 
		return
	play_btn.play_sound(GameManager.POSITIVE_CLICK)
	GameManager.load_main_screen()


func _on_go_back_pressed() -> void:
	credits_window.hide()


func _on_credits_pressed() -> void:
	if are_prompts_showing(): 
		return
	credits.play_sound(GameManager.POSITIVE_CLICK)
	credits_window.show()


func _on_go_back_instructions_pressed() -> void:
	instructions_window.hide()


func _on_how_to_play_pressed() -> void:
	if are_prompts_showing(): 
		return
	how_to_play.play_sound(GameManager.POSITIVE_CLICK)
	instructions_window.show()
