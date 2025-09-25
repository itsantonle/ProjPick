extends Button

class_name TaskItem

enum TaskItemType{
	ColletibleTask,
	CompletedProjectsTask,
	RelationshipTask, 
	EventTask, 
}

@export var task_item_info: TaskItemResource = TaskItemResource.new()
@export var completed: bool = false 

func _enter_tree() -> void:
	SignalHub.on_complete_task.connect(on_complete_task)


	
func on_complete_task(item: CollectibleItem.CollectibleItemType, task_id: int, amount:int, btn: SideBar.SpawnBtnType): 
	check_if_complete()
	
	
func _ready() -> void:
	get_text_desc()
	if completed: 
		icon = GameManager.BUTTON_TASK_LIST_COMPLETED
	else: 
		icon =  GameManager.BUTTON_TASK_LIST_INCOMPLETED
		
func get_text_desc() -> void: 
	match task_item_info.type: 
		TaskItemType.ColletibleTask:
			text = "You need to collect %dx %s!" % [task_item_info.amount, CollectibleItem.CollectibleItemType.keys()[task_item_info.collectible]]
		TaskItemType.CompletedProjectsTask: 
			text = "You need to complete %d projects!" % task_item_info.amount
		TaskItemType.RelationshipTask: 
			text = "You need to have oompleted a task for %s %dx!" % [StatusManager.CharType.keys()[task_item_info.char], task_item_info.amount]
		TaskItemType.EventTask: 
			text = "You need to handle a %dx %s occurences" % [task_item_info.amount ,StatusManager.EventType.keys()[task_item_info.event]]
		_: 
			text = ""
	
func check_if_complete() -> bool: 
		
	match task_item_info.type: 
		TaskItemType.ColletibleTask: 
			if StatusManager._items_gotten.has(task_item_info.collectible) and StatusManager._items_gotten[task_item_info.collectible] >= task_item_info.amount: 
				completed = true
				icon = GameManager.BUTTON_TASK_LIST_COMPLETED
				return true 
			else: 
				completed = false
				icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
				return false
				
		TaskItemType.CompletedProjectsTask: 
			if StatusManager._completed_projects >= task_item_info.amount: 
				completed = true
				icon = GameManager.BUTTON_TASK_LIST_COMPLETED
				return true
			else:
				completed = false
				icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
				return false
				
		TaskItemType.RelationshipTask:
			if StatusManager._characters_relationships.has(task_item_info.char): 
				var valid_amount = clamp(task_item_info.amount, 0, 5)
				if StatusManager._characters_relationships[task_item_info.char] >= valid_amount: 
					completed = true
					icon = GameManager.BUTTON_TASK_LIST_COMPLETED
					return true
				else: 
					completed = false
					icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
					return false
			else: 
				completed = false
				icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
				return false
			
		TaskItemType.EventTask: 
			if StatusManager._events_handled_stats.has(task_item_info.event): 
				if StatusManager._events_handled_stats[task_item_info.event] >= task_item_info.amount: 
					completed = true
					icon = GameManager.BUTTON_TASK_LIST_COMPLETED
					return true
				else: 
					completed = false
					icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
					return false
			else: 
				completed = false
				icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
				return false
		_: 
			completed = false
			icon = GameManager.BUTTON_TASK_LIST_INCOMPLETED
			return false 
			
			
