@tool
extends EditorScript

func _run():
	var base_path := "res://Resources/ProjectsResources/"
	var titles := [
		"Prototype Pitch", "UI Audit", "Narrative Sync", "Bug Bash",
		"Refactor Sprint", "Design Jam", "Client Review", "QA Round",
		"Performance Test", "Final Polish", "Team Sync", "Moodboard Session",
		"Accessibility Review", "Deadline Crunch", "Feature Freeze",
		"Postmortem Prep", "Creative Debrief", "Tech Debt Dive",
		"Playtest Analysis", "Release Planning", "Cross-Team Sync",
		"Innovation Sprint", "Code Smell Hunt", "UX Refinement",
		"Localization Review", "Pipeline Stress Test", "Mentorship Round",
		"Design Systems Audit", "Narrative Rewrite", "Animation Polish",
		"Tooling Feedback", "Onboarding Review", "Live Ops Planning",
		"Community Pulse", "Patch Forecast", "Regression Sweep",
		"Feature Showcase", "Workflow Jam", "Sprint Retrospective",
		"Design QA", "Performance Profiling", "Creative Sync",
		"Bug Regression", "Deadline Extension", "Narrative QA",
		"Prototype Debrief", "Tech Sync", "Visual Polish",
		"Release QA", "Post-Launch Review", "Team Morale Check"
	]

	var all_collectibles := [
		CollectibleItem.CollectibleItemType.StrategicQuality,
		CollectibleItem.CollectibleItemType.DecisiveCommunication,
		CollectibleItem.CollectibleItemType.SystemsThinking,
		CollectibleItem.CollectibleItemType.ChaoticPrecision,
		CollectibleItem.CollectibleItemType.CharismaticDisruption,
		CollectibleItem.CollectibleItemType.PatternGenius,
		CollectibleItem.CollectibleItemType.RelenlessAutonomy,
		CollectibleItem.CollectibleItemType.ObsessiveMastery,
		CollectibleItem.CollectibleItemType.QuietEmpathy,
		CollectibleItem.CollectibleItemType.None
	]

	var non_none_collectibles := all_collectibles.filter(func(c): return c != CollectibleItem.CollectibleItemType.None)
	var work_days := StatusManager.WorkDay.values()

	for i in titles.size():
		var proj := ProjectButtonResource.new()
		proj.id = i + 1
		proj.title = titles[i]

		# Valid spawn day/time: Monday–Friday, but not Friday at time 1
		var spawn_day_index := randi() % work_days.size()
		var spawn_time := randi() % 23 + 1

		while spawn_day_index == StatusManager.WorkDay.Friday and spawn_time == 1:
			spawn_day_index = randi() % work_days.size()
			spawn_time = randi() % 23 + 1

		var spawn_day :StatusManager.WorkDay = work_days[spawn_day_index]
		proj.spawn_day = spawn_day
		proj.spawn_time = spawn_time

		# Generate valid future deadline (reverse time logic)
		var deadline_day_index := spawn_day_index
		var valid_deadline_found := false

		while deadline_day_index < work_days.size():
			var possible_times := []

			if deadline_day_index == spawn_day_index:
				for t in range(1, spawn_time):
					possible_times.append(t)
			else:
				for t in range(1, 24):
					possible_times.append(t)

			if possible_times.size() > 0:
				proj.deadline_day = work_days[deadline_day_index]
				proj.deadline_time = possible_times[randi() % possible_times.size()]
				valid_deadline_found = true
				break

			deadline_day_index += 1

		if not valid_deadline_found:
			push_error("No valid deadline found for project %d" % proj.id)
			continue

		proj.description = "You're assigned to: %s. Deliver something meaningful before the deadline." % titles[i]

		# Assign collectibles
		proj.collectible1 = all_collectibles[randi() % all_collectibles.size()]
		proj.collectible2 = all_collectibles[randi() % all_collectibles.size()]
		proj.givenup_collectible = non_none_collectibles[randi() % non_none_collectibles.size()]

		# Generate 3 rich choices
		var choice_texts = [
			"Take initiative and propose a bold new approach.",
			"Support the team by refining existing ideas.",
			"Step back and observe the dynamics before acting."
		]

		for j in 3:
			var choice := ChoiceButtonType.new()
			choice.choice_text = "%s (%s)" % [choice_texts[j], titles[i]]
			choice.active = true
			choice.icon_img = null

			var cons := ChoiceConsequence.new()
			cons.energy_val = randi() % 41 - 20
			cons.conf_val = randi() % 41 - 20
			cons.time_val = -(randi() % 5 + 1)

			choice.cho_cons = cons
			match j:
				0: proj.choice1 = choice
				1: proj.choice2 = choice
				2: proj.choice3 = choice

		var save_path := base_path + "Project_%d.tres" % (i + 1)
		var result := ResourceSaver.save(proj, save_path)
		if result != OK:
			push_error("Failed to save resource at %s" % save_path)
