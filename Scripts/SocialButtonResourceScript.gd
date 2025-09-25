@tool
extends EditorScript

func _run():
	var save_path := "res://Resources/SocialButtonResources/"
	var dir := DirAccess.open(save_path)
	if dir == null:
		DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(save_path))
		print("Created directory: ", save_path)

	var work_days := StatusManager.WorkDay.values()
	var button_types := SocialButton.SocialButtonType.values()
	var collectible_types := CollectibleItem.CollectibleItemType.values()

	var id_counter := 1
	for day in work_days:
		var count := randi() % 3 + 3  # Random between 3 and 5
		for i in range(count):
			var resource := SocialButtonResource.new()
			resource.id = id_counter
			resource.spawn_day = day
			resource.type = button_types[randi() % button_types.size()]
			resource.collectible = collectible_types[randi() % collectible_types.size()]
			resource.event_name = "Event_%d" % id_counter
			resource.event_description = "This is a generated event for %s." % StatusManager.WorkDay.keys()[day]

			# Create nested ChoiceConsequence
			var consequence := ChoiceConsequence.new()
			consequence.energy_val = randi() % 21 - 10  # -10 to +10
			consequence.conf_val = randi() % 21 - 10
			consequence.time_val = randi() % 7 - 3      # -3 to +3

			# Create nested ChoiceButtonType
			var choice := ChoiceButtonType.new()
			choice.choice_text = "Do you want to engage with Event %d?" % id_counter
			choice.cho_cons = consequence
			choice.active = true
			choice.icon_img = null  # Optional: assign a default texture if needed

			resource.choice = choice

			var file_name := "Event_%d.tres" % id_counter
			var full_path := save_path + file_name

			var result := ResourceSaver.save(resource, full_path)
			if result != OK:
				push_error("Failed to save: %s (code %d)" % [full_path, result])
			else:
				print("Saved: ", full_path)

			id_counter += 1

	print("Successfully generated %d SocialButtonResources across all weekdays." % (id_counter - 1))
