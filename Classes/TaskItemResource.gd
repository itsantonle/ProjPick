extends Resource


class_name TaskItemResource

@export var spawn_day: StatusManager.WorkDay = StatusManager.WorkDay.Monday
@export var type: TaskItem.TaskItemType
@export var description: String = "This is the description"
@export var amount: int = 1
@export var collectible: CollectibleItem.CollectibleItemType= CollectibleItem.CollectibleItemType.None
@export var event: StatusManager.EventType = StatusManager.EventType.None
@export var char: StatusManager.CharType = StatusManager.CharType.None
