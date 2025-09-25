extends TextureButton

class_name CollectibleItem
@export var is_pressable: bool = true
enum CollectibleItemType {
	StrategicQuality, 
	DecisiveCommunication, 
	SystemsThinking, 
	ChaoticPrecision, 
	CharismaticDisruption, 
	PatternGenius, 
	RelenlessAutonomy, 
	ObsessiveMastery, 
	QuietEmpathy,
	None
}
@export var collectible_info: CollectibleItemResource
var default_text :Texture2D = CollectionHandler.get_collectible_texture(CollectibleItemType.None)
func _enter_tree() -> void:
	SignalHub.on_complete_task.connect(on_complete_task)
	
func _ready() -> void:
	#change to question mark sprite 
	#print(collectible_info.type)
	#texture_normal = CollectionHandler.get_collectible_texture(collectible_info.type)
	if !collectible_info: 
		texture_normal = default_text
	display_text(collectible_info.type)
	disabled = !is_pressable

func display_text(type: CollectibleItemType) -> void: 
	if StatusManager._collected_items.has(type): 
		texture_normal = CollectionHandler.get_collectible_texture(type)
	else: 
		texture_normal = default_text 
		
func on_complete_task(item: CollectibleItem.CollectibleItemType, task_id: int, amount:int, btn: SideBar.SpawnBtnType): 
	#texture_normal = CollectionHandler.get_collectible_texture(collectible_info.type)
	display_text(collectible_info.type)

		
		
# add icon param soon
func get_col_item_info() -> CollectibleItemResource:
	return collectible_info


func _on_pressed() -> void:
	SignalHub.emit_on_collectible_btn_pressed(collectible_info)
