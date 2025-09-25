extends Control
class_name ProjectPrompt

@onready var title_label: RichTextLabel = $MarginContainer/VB/HB/Title
@onready var deadline_label: RichTextLabel = $MarginContainer/VB/HB/Deadline
@onready var choice_button: ChoiceButton = $MarginContainer/VB/ChoiceButton
@onready var choice_button_2: ChoiceButton = $MarginContainer/VB/ChoiceButton2
@onready var choice_button_3: ChoiceButton = $MarginContainer/VB/ChoiceButton3
@onready var details: RichTextLabel = $MarginContainer/VB/Details



	
func setup_project_prompt(prompt_info: ProjectButtonResource):
	#deadline_label.text = CollectibleItem.CollectibleItemType.keys()[prompt_info.collectible1]
	title_label.text = prompt_info.title
	details.text = prompt_info.description
	deadline_label.text = "Deadline: " + StatusManager.get_date_string(prompt_info.deadline_day, prompt_info.deadline_time)
	setup_buttons(prompt_info)



func setup_buttons(prompt_info: ProjectButtonResource) -> void: 
	print("Hello", CollectibleItem.CollectibleItemType.keys()[prompt_info.collectible1])
	
	var choice_1 = prompt_info.choice1
	var choice_2 = prompt_info.choice2
	var choice_3 = prompt_info.choice3
	var given_up_col_info: CollectibleItemResource = CollectionHandler.get_collectible_info(prompt_info.givenup_collectible)
	var ico_1 =CollectionHandler.get_collectible_texture(prompt_info.collectible1)
	var ico_2 = CollectionHandler.get_collectible_texture(prompt_info.collectible2)
	var give_up_icon = CollectionHandler.get_collectible_texture(prompt_info.givenup_collectible)
	choice_button.set_up_button(prompt_info.id, prompt_info.collectible1, prompt_info.choice1.choice_text, true,  choice_1.cho_cons.conf_val, choice_1.cho_cons.energy_val, choice_1.cho_cons.time_val, 1, false, ico_1,false, SocialButton.SocialButtonType.None, "")
	choice_button_2.set_up_button(prompt_info.id,prompt_info.collectible2, prompt_info.choice2.choice_text, true, choice_2.cho_cons.conf_val, choice_2.cho_cons.energy_val, choice_2.cho_cons.time_val,1, false, ico_2, false, SocialButton.SocialButtonType.None, "")
	choice_button_3.set_up_button(prompt_info.id,prompt_info.givenup_collectible, prompt_info.choice3.choice_text, false, given_up_col_info.conf_val, given_up_col_info.ener_val, given_up_col_info.time_val,-1, true, give_up_icon , false, SocialButton.SocialButtonType.None, "")
	
	
func _on_go_back_pressed() -> void:
	hide()
