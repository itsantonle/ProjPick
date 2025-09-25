@tool
extends EditorScript

func _run():
	var save_path := "res://Resources/TaskItemResources/"
	var dir := DirAccess.open(save_path)
	if dir == null:
		DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(save_path))
		print("Created directory: ", save_path)

	var work_days := [
		StatusManager.WorkDay.Monday,
		StatusManager.WorkDay.Tuesday,
		StatusManager.WorkDay.Wednesday,
		StatusManager.WorkDay.Thursday,
		StatusManager.WorkDay.Friday
	]

	var task_types := TaskItem.TaskItemType.values()
	var collectible_types := CollectibleItem.CollectibleItemType.values()
	var event_types := StatusManager.EventType.values()

	var descriptions := {
		TaskItem.TaskItemType.ColletibleTask: "Collect items to complete your goal.",
		TaskItem.TaskItemType.CompletedProjectsTask: "Finish projects to progress.",
		TaskItem.TaskItemType.RelationshipTask: "Build relationships through tasks.",
		TaskItem.TaskItemType.EventTask: "Handle events with precision."
	}

	var task_index := 1
	for day_index in range(work_days.size()):
		for i in range(5):
			var resource := TaskItemResource.new()
			resource.spawn_day = work_days[day_index]

			var type = task_types[randi() % task_types.size()]
			resource.type = type
			resource.amount = randi() % 5 + 1
			resource.description = descriptions.get(type, "This is the description")

			match type:
				TaskItem.TaskItemType.ColletibleTask:
					resource.collectible = collectible_types[randi() % collectible_types.size()]
				TaskItem.TaskItemType.EventTask:
					resource.event = event_types[randi() % event_types.size()]
				_: pass

			var file_name := "Task_%d.tres" % task_index
			var full_path := save_path + file_name

			var result = ResourceSaver.save(resource, full_path)
			if result != OK:
				push_error("Failed to save: %s (code %d)" % [full_path, result])
			else:
				print("Saved: ", full_path)

			task_index += 1

	print(" Successfully generated 25 TaskItemResources as Task_1 through Task_25.")
