extends Resource 

class_name ProjectButtonResource

@export var id: int = 1
@export var title: String = "Placeholder Title"
@export var spawn_day: StatusManager.WorkDay = StatusManager.WorkDay.Monday
@export var spawn_time: int = StatusManager.START_TIME
@export var deadline_day: StatusManager.WorkDay = StatusManager.WorkDay.Monday
@export var deadline_time: int = 23
@export var description: String = "This is a placeholder description"

#collectible items
@export var collectible1: CollectibleItem.CollectibleItemType  = CollectibleItem.CollectibleItemType.None
@export var collectible2: CollectibleItem.CollectibleItemType  = CollectibleItem.CollectibleItemType.None
@export var givenup_collectible: CollectibleItem.CollectibleItemType  = CollectibleItem.CollectibleItemType.None


# must be choice button
@export var choice1: ChoiceButtonType  
@export var choice2: ChoiceButtonType
@export var choice3: ChoiceButtonType
