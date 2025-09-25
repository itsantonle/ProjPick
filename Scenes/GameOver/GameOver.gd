extends Control

class_name  GameOver



func _ready() -> void:
	pass
	
func _on_retry_pressed() -> void:
	StatusManager.reset_all_global_status()
	Dialogic.VAR.reset()
	print("comp_ project: ",StatusManager._completed_projects,"day: ", StatusManager._cur_day,"time: " , StatusManager._cur_time, "rel: ", StatusManager._characters_relationships, "collec: ", StatusManager._collected_items, "global_coll: ", StatusManager._items_gotten)
	print(Dialogic.VAR.Chars.Adam.affection)
	GameManager.load_main_screen()
	


func _on_home_btn_pressed() -> void:
	StatusManager.reset_all_global_status()
	Dialogic.VAR.reset()
	GameManager.load_title_screen()
