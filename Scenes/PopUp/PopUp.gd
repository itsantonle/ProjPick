extends Control
class_name PopUp
@onready var collectible_item: CollectibleItem = $MarginContainer/VBoxContainer/CollectibleItem
@onready var gained_label: Label = $MarginContainer/VBoxContainer/GainedLabel
var gain_text: String = ""
func setup_col_popup(amount:int, collectible: CollectibleItem.CollectibleItemType ): 
	if amount < 0:
		gain_text = "lost"
	else: 
		gain_text = "gained"
	collectible_item.collectible_info = CollectionHandler.get_collectible_info(collectible)
	gained_label.text = "You %s %dx %s" % [gain_text,amount,  CollectibleItem.CollectibleItemType.keys()[collectible]]
