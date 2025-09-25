extends Control

@onready var give_up: ActionBtn = $GiveUp

func _on_give_up_pressed() -> void:
	Dialogic.VAR.reset()
	StatusManager.reset_all_global_status()
	give_up.play_sound(GameManager.POSITIVE_CLICK)
	GameManager.load_title_screen()
