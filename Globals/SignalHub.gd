extends Node

signal on_increment_energy_bar(amount: int)
signal on_increment_conf_bar(amount:int) 
signal on_increment_time(amount:int)
signal on_show_prompt_info(prompt_info: ProjectButtonResource)
signal on_complete_task(item: CollectibleItem.CollectibleItemType, task_id: int,  amount:int, btn: SideBar.SpawnBtnType) 
signal on_collectible_btn_pressed(col_info: CollectibleItemResource)
signal on_next_day(day: StatusManager.WorkDay)
signal on_social_btn_pressed(soc_info: SocialButtonResource)


func emit_on_increment_energy_bar(amount:int): 
	on_increment_energy_bar.emit(amount)
	
func emit_on_increment_conf_bar(amount:int) : 
	on_increment_conf_bar.emit(amount)
	
func emit_on_increment_time(amount:int): 
	on_increment_time.emit(amount)
	
func emit_on_show_prompt_info(prompt_info: ProjectButtonResource): 
	on_show_prompt_info.emit(prompt_info)
	
func emit_on_complete_task(item: CollectibleItem.CollectibleItemType, task_id: int, amount:int, btn: SideBar.SpawnBtnType): 
	on_complete_task.emit(item, task_id, amount, btn)
	
func emit_on_collectible_btn_pressed(col_info: CollectibleItemResource): 
	on_collectible_btn_pressed.emit(col_info)

func emit_on_next_day(day: StatusManager.WorkDay) -> void: 
	on_next_day.emit(day)

func emit_on_social_btn_pressed(soc_info: SocialButtonResource) -> void: 
	on_social_btn_pressed.emit(soc_info)
