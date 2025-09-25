@tool
extends EditorScript

func _run():
	var save_path := "res://Resources/CollectibleResources/"
	var dir := DirAccess.open(save_path)
	if dir == null:
		DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(save_path))
		print("Created directory: ", save_path)

	var descriptions := {
		"StrategicQuality": "You excel at long-term planning and adaptive decision-making.",
		"DecisiveCommunication": "You cut through ambiguity with clarity and confidence.",
		"SystemsThinking": "You see the big picture and understand how parts interconnect.",
		"ChaoticPrecision": "You thrive in disorder, finding sharp solutions in the noise.",
		"CharismaticDisruption": "You challenge norms with charm and boldness.",
		"PatternGenius": "You detect hidden structures and use them to your advantage.",
		"RelenlessAutonomy": "You pursue goals with fierce independence and drive.",
		"ObsessiveMastery": "You refine skills with intense focus and dedication.",
		"QuietEmpathy": "You listen deeply and respond with thoughtful care.",
		"None": "You haven't discovered this trait yet."
	}

	for type_name in descriptions.keys():
		var resource := CollectibleItemResource.new()
		resource.type = CollectibleItem.CollectibleItemType[type_name]
		resource.description = descriptions[type_name]

		var file_name := "%sResource.tres" % type_name
		var full_path := save_path + file_name

		var result := ResourceSaver.save(resource, full_path)  # ✅ Correct order: path, then resource
		if result != OK:
			push_error("Failed to save: %s (code %d)" % [full_path, result])
		else:
			print("Saved: ", full_path)
