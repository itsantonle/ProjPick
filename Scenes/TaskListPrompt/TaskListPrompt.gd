extends MarginContainer
class_name TaskListPrompt

@onready var day_label: Label = $VB/DayLabel
@onready var task_item_continer: VBoxContainer = $VB/MarginContainer/ScrollContainer/TaskItemContiner

const TASK_ITEM = preload("res://Scenes/TaskItem/TaskItem.tscn")

var tasks: Array[TaskItemResource]

func _enter_tree() -> void:
	SignalHub.on_next_day.connect(on_next_day)

func _exit_tree() -> void:
	SignalHub.on_next_day.disconnect(on_next_day)
	
func _ready() -> void:
	for i in 22:
		var path = "res://Resources/TaskItemResources/Task_%d.tres" % (i + 1)
		var res = load(path)
		if res is TaskItemResource:
			tasks.append(res)
			
	instantiate_task_items(StatusManager._cur_day)
	
func on_next_day(day: StatusManager.WorkDay) -> void: 
	clear_tasks()
	test_complete()
	instantiate_task_items(day)
	
func _on_go_back_pressed() -> void:
	hide()
	
func clear_tasks() -> void: 
	for child in task_item_continer.get_children(): 
		if child is TaskItem: 
			child.queue_free()
			
func set_up_task_prompt() -> void: 
	day_label.text = StatusManager.WorkDay.keys()[StatusManager._cur_day]
	for child in task_item_continer.get_children(): 
		if child is TaskItem: 
			child.check_if_complete()
	
			
func instantiate_task_items(day: StatusManager.WorkDay) -> void:
	if !tasks: 
		return 
	for task in tasks: 
		if task.spawn_day == day: 
			var nt: TaskItem = TASK_ITEM.instantiate()
			nt.task_item_info = task
			task_item_continer.add_child(nt)
			
func test_complete() -> void: 
	for child in task_item_continer.get_children(): 
		if child is TaskItem: 
			print("child name", child.task_item_info.description)
			print("child completed: " , child.completed)
			if !child.completed: 
				GameManager.load_game_over_screen()
				
