
extends Node

const RESOURCES = {
CollectibleItem.CollectibleItemType.StrategicQuality: preload("res://Resources/CollectibleResources/StrategicQualityResource.tres"),
CollectibleItem.CollectibleItemType.DecisiveCommunication: preload("res://Resources/CollectibleResources/DecisiveCommunicationResource.tres"),
CollectibleItem.CollectibleItemType.SystemsThinking: preload("res://Resources/CollectibleResources/SystemsThinkingResource.tres"),
CollectibleItem.CollectibleItemType.ChaoticPrecision: preload("res://Resources/CollectibleResources/ChaoticPrecisionResource.tres"),
CollectibleItem.CollectibleItemType.CharismaticDisruption: preload("res://Resources/CollectibleResources/CharismaticDisruptionResource.tres"),
CollectibleItem.CollectibleItemType.PatternGenius: preload("res://Resources/CollectibleResources/PatternGeniusResource.tres"),
CollectibleItem.CollectibleItemType.RelenlessAutonomy: preload("res://Resources/CollectibleResources/RelenlessAutonomyResource.tres"),
CollectibleItem.CollectibleItemType.ObsessiveMastery: preload("res://Resources/CollectibleResources/ObsessiveMasteryResource.tres"),
CollectibleItem.CollectibleItemType.QuietEmpathy: preload("res://Resources/CollectibleResources/QuietEmpathyResource.tres"),
CollectibleItem.CollectibleItemType.None: preload("res://Resources/CollectibleResources/NoneResource.tres")
}


# preload all the texture of the resources here
const RESOURCES_TEXT = {
CollectibleItem.CollectibleItemType.ChaoticPrecision: preload("res://Assets/Collections/col_chaotic_prec.png"),
CollectibleItem.CollectibleItemType.CharismaticDisruption:  preload("res://Assets/Collections/col_char_distraction.png"), 
CollectibleItem.CollectibleItemType.DecisiveCommunication: preload("res://Assets/Collections/col_decisive_com.png"), 
CollectibleItem.CollectibleItemType.None: preload("res://Assets/Collections/col_none.png"), 
CollectibleItem.CollectibleItemType.ObsessiveMastery:  preload("res://Assets/Collections/col_obsessive_mastery.png"), 
CollectibleItem.CollectibleItemType.PatternGenius: preload("res://Assets/Collections/col_pattern_geninus.png"), 
CollectibleItem.CollectibleItemType.QuietEmpathy: preload("res://Assets/Collections/col_quiet_empathy.png"), 
CollectibleItem.CollectibleItemType.RelenlessAutonomy: preload("res://Assets/Collections/col_relentless_auto.png"), 
CollectibleItem.CollectibleItemType.StrategicQuality: preload("res://Assets/Collections/col_strategic_quality.png"), 
CollectibleItem.CollectibleItemType.SystemsThinking: preload("res://Assets/Collections/col_sys_thinking.png")
}
func get_collectible_info(item_type: CollectibleItem.CollectibleItemType) -> CollectibleItemResource:
	if RESOURCES.has(item_type):
		return RESOURCES[item_type]
	push_warning("CollectibleItemType not found: %s" % str(item_type))
	return null

func get_collectible_texture(item_type: CollectibleItem.CollectibleItemType) -> Texture2D: 
	if RESOURCES_TEXT.has(item_type): 
		return RESOURCES_TEXT[item_type]
	push_warning("CollectibleItemType not found: %s" % str(item_type))
	return null
	
