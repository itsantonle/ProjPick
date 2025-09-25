extends MarginContainer
class_name CollctionPrompt

@onready var description_label: RichTextLabel = $HBoxContainer/VBoxContainer/DescriptionLabel
@onready var header_label: Label = $HBoxContainer/VBoxContainer/HeaderLabel
@onready var amount_label: Label = $HBoxContainer/VBoxContainer/AmountLabel

func _enter_tree() -> void:
	SignalHub.on_collectible_btn_pressed.connect(on_collectible_btn_pressed)

func global_has_col_type(col_info: CollectibleItemResource) -> bool: 
	return true if StatusManager._collected_items.has(col_info.type) else false
		
	
func on_collectible_btn_pressed(col_info: CollectibleItemResource): 
	#work on changing the textures 
	if !global_has_col_type(col_info): 
		col_info = CollectionHandler.get_collectible_info(CollectibleItem.CollectibleItemType.None)
	amount_label.text = "Currently Have: 0"
	if global_has_col_type(col_info): 
		amount_label.text = "Currently Have: " + str(StatusManager._collected_items[col_info.type])  + "\n" + "Collected So Far: " + str(StatusManager._items_gotten[col_info.type])
	header_label.text = CollectibleItem.CollectibleItemType.keys()[col_info.type]
	
	description_label.text = col_info.description + "\n\n Status Effects may include:\n %d Time\n %d Energy\n  %d Confusion" %[col_info.time_val, col_info.ener_val, col_info.conf_val] 

func _on_button_pressed() -> void:
	amount_label.text = ""
	header_label.text = "None Selected"
	description_label.text = "Please select a Collectible on the left"
	hide()
	
