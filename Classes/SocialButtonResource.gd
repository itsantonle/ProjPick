extends Resource

class_name SocialButtonResource

@export var id:int = 1
@export var type: SocialButton.SocialButtonType = SocialButton.SocialButtonType.Relationship
@export var button_texture: Texture2D
@export var choice: ChoiceButtonType
@export var collectible:  CollectibleItem.CollectibleItemType  = CollectibleItem.CollectibleItemType.None
@export var event_name: String = "Event Name"
@export var event_description: String  = "Event Description"
@export var spawn_day: StatusManager.WorkDay = StatusManager.WorkDay.Monday
@export var spawn_time: int = 23
