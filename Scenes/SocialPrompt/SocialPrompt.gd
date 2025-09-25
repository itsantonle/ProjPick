extends Control
class_name SocialPrompt

@onready var name_label: RichTextLabel = $MarginContainer/VB/HB/NameLabel
@onready var encounter_type: RichTextLabel = $MarginContainer/VB/HB/EncounterType
@onready var choice_button: ChoiceButton = $MarginContainer/VB/ChoiceButton
@onready var details: RichTextLabel = $MarginContainer/VB/Details
@onready var image_box: TextureRect = $MarginContainer/VB/ImageBox


func _on_go_back_pressed() -> void:
	hide()
	
func setup_prompt(soc_info: SocialButtonResource) -> void: 
	var choice = soc_info.choice 
	var collectible = soc_info.collectible
	var btn_type = soc_info.type
	var btn_text: String = "You need to give " + CollectibleItem.CollectibleItemType.keys()[collectible] + " to comply with: " + soc_info.event_name
	choice_button.set_up_button(soc_info.id,collectible, btn_text, false,0, 0, 0, -1, true, CollectionHandler.get_collectible_texture(collectible),true , soc_info.type, soc_info.event_name)
	choice_button.setup_btn_text(btn_text)
	name_label.text = soc_info.event_name
	encounter_type.text = SocialButton.SocialButtonType.keys()[soc_info.type] + " Occurence"
	details.text = soc_info.event_description
	if btn_type == SocialButton.SocialButtonType.Relationship: 
		var char = StatusManager.get_rel_enum_from_event(soc_info.event_name)
		image_box.texture = GameManager.get_rel_ev_texture(char)
		
	elif btn_type == SocialButton.SocialButtonType.Event: 
		var ev = StatusManager.get_ev_enum_from_event(soc_info.event_name)
		image_box.texture = GameManager.get_occ_ev_texture(ev)
