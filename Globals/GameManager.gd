extends Node

#screebs
const MAIN = preload("res://Scenes/Main/Main.tscn")
const FINISH_SCREEN = preload("res://Scenes/FinishScreen/FinishScreen.tscn")
const GAME_OVER_SCREEB = preload("res://Scenes/GameOver/GameOver.tscn")
const TITLE_SCREEN = preload("res://Scenes/TitleScreen/TitleScreen.tscn")

#sounds 
const POSITIVE_CLICK =preload("res://Assets/SFX/707041__vilkas_sound__vs-button-click-04.mp3") 	
const NEGATIVE_CLICK =preload("res://Assets/SFX/372198__original_sound__error-bleep-3.mp3")
const WRTING_SOUND = preload("res://Assets/SFX/335519__newagesoup__writing-short-9.wav")
const CRUMPLING_SOUND = preload("res://Assets/SFX/706505__tosha73__crumpling-paper-008.wav")
const NOTIF_SOUND = preload("res://Assets/SFX/750607__deadrobotmusic__notification-sound-1.wav")
const SUCCESS_SOUND= preload("res://Assets/SFX/322930__rhodesmas__success-03.wav")
const FAIL_SOUND = preload("res://Assets/SFX/335906__littlerainyseasons__fail.mp3")
const TIME_BLINK = preload("res://Assets/SFX/468852__christianand__26_pestaneo_ruidoso.wav")
const APPROVAL_PERSON_SOUND = preload("res://Assets/SFX/469604__bolkmar__voice-male-humming-positive.wav")
const BAR_DECREASE = preload("res://Assets/SFX/342684__michael_kur95__decrease-02.wav")
const BAR_DECREASE_AMP = preload("res://Assets/SFX/539672__jhyland__back-sfx.mp3")
const CLOCK_TICK = preload("res://Assets/SFX/57211__mab__mab-clock-tick-1-20080713.wav")
const BAR_INCREASE = preload("res://Assets/SFX/257227__javierzumer__ui-interface-positive.wav")
const PAPER_FLIP_SOUND = preload("res://Assets/SFX/615335__rookster__paper_flip_03.wav")
const MAGIC_UI_SOUND = preload("res://Assets/SFX/825572__akelley6__magic-ui.wav")
#rest scenes
const REST_BAD_SLEEP = preload("res://Assets/Scenes/Rest/rest_bad_sleep.png")
const REST_INSOMNIA = preload("res://Assets/Scenes/Rest/rest_insomnia.png")
const REST_SLEPT_OK = preload("res://Assets/Scenes/Rest/rest_slept_ok.png")
const REST_ENERGIZED = preload("res://Assets/Scenes/Rest/rest_energized.png")
const REST_OVERSLEPT = preload("res://Assets/Scenes/Rest/rest_overslept.png")

#socialize scenes
const SOCIALIZE_AWKWARD_MEETUP = preload("res://Assets/Scenes/Socialize/socialize_awkward_meetup.png")
const SOCIALIZE_DEEP_TALK = preload("res://Assets/Scenes/Socialize/socialize_deep_talk.png")
const SOCIALIZE_PARTY_OUT = preload("res://Assets/Scenes/Socialize/socialize_party_out.png")
const SOCIALIZE_TOOK_A_BREAK = preload("res://Assets/Scenes/Socialize/socialize_took_a_break.png")
const SOCIALIZE_WENT_SHOPPING = preload("res://Assets/Scenes/Socialize/socialize_went_shopping.png")

#taskList buttons
const BUTTON_TASK_LIST_COMPLETED = preload("res://Assets/Buttons/button_task_list_completed.png")
const BUTTON_TASK_LIST_INCOMPLETED = preload("res://Assets/Buttons/button_task_list_incompleted.png")

#soc buttons
const SOC_BTN_DISASTER = preload("res://Assets/Buttons/soc_btn_disaster.png")
const SOC_BTN_RELATION = preload("res://Assets/Buttons/soc_btn_relation.png")
const SOC_BTN_TOO_CONFUSED = preload("res://Assets/Buttons/soc_btn_too_confused.png")
#main_backgrounds
const CAFE_BG = preload("res://Assets/Backgrounds/cafe_bg.png")
const GROCERY_BG = preload("res://Assets/Backgrounds/grocery_bg.png")
const MAIN_BG = preload("res://Assets/Backgrounds/main-bg.jpg")
const MEETING_ROOM_BG = preload("res://Assets/Backgrounds/meeting_room_bg.png")
const OFFICES_BG = preload("res://Assets/Backgrounds/offices_bg.png")
const TOWN_BG = preload("res://Assets/Backgrounds/town_bg.png")


#social events
const SOCIAL_EVT_ADAM = preload("res://Assets/Scenes/SocialEvents/social_evt_adam.png")
const SOCIAL_EVT_CHELSEA = preload("res://Assets/Scenes/SocialEvents/social_evt_chelsea.png")
const SOCIAL_EVT_CONFUSION = preload("res://Assets/Scenes/SocialEvents/social_evt_confusion.png")
const SOCIAL_EVT_ENERGY = preload("res://Assets/Scenes/SocialEvents/social_evt_energy.png")
const SOCIAL_EVT_JEAN = preload("res://Assets/Scenes/SocialEvents/social_evt_jean.png")
const SOCIAL_EVT_TIME = preload("res://Assets/Scenes/SocialEvents/social_evt_time.png")

#PROJ BUTN
const PROJ_BTN_TEXT_WHITE = preload("res://Assets/Buttons/proj_btn_text_white.png")

#WEEKEND DATE:
const ADAM_WE_1 = preload("res://Assets/FinalScenes/Adam_WE/adam_we_1.png")
const ADAM_WE_2 = preload("res://Assets/FinalScenes/Adam_WE/adam_we_2.png")
const CHELSEA_WE_1 = preload("res://Assets/FinalScenes/Chelsea_WE/chelsea_we_1.png")
const CHELSEA_WE_2 = preload("res://Assets/FinalScenes/Chelsea_WE/chelsea_we_2.png")
const JEAN_WE_1 = preload("res://Assets/FinalScenes/Jean_WE/jean_we_1.png")
const JEAN_WE_2_ = preload("res://Assets/FinalScenes/Jean_WE/jean_we_2..png")


#EXTRA END SCENES
const FIN_ADAM_IMPRESSED = preload("res://Assets/FinalScenes/fin_adam_impressed.png")
const FIN_ASKED_ABOUT_ADAM_LIFE = preload("res://Assets/FinalScenes/fin_asked_about_adam_life.png")
const FIN_ASKED_FOR_A_RAISE = preload("res://Assets/FinalScenes/fin_asked_for_a_raise.png")
const FIN_ASKED_FOR_SNACKS = preload("res://Assets/FinalScenes/fin_asked_for_snacks.png")
const FIN_CHELSEA_RATTED_OUT = preload("res://Assets/FinalScenes/fin_chelsea_ratted_out.png")
const FIN_CHELSEA_RIVALRY = preload("res://Assets/FinalScenes/fin_chelsea_rivalry.png")
const FIN_JEAN_QUITS_JOB = preload("res://Assets/FinalScenes/fin_jean_quits_job.png")
const FIN_JIN_TOLD_SIENCE_NOT_ANSWER = preload("res://Assets/FinalScenes/fin_jin_told_sience_not_answer.png")
const FIN_TEAM_LUNCH = preload("res://Assets/FinalScenes/fin_team_lunch.png")

func get_rel_ev_texture(char: StatusManager.CharType) -> Texture2D: 
	match char: 
		StatusManager.CharType.Adam: 
			return SOCIAL_EVT_ADAM
		StatusManager.CharType.Jean: 
			return SOCIAL_EVT_JEAN
		StatusManager.CharType.Chelsea: 
			return SOCIAL_EVT_CHELSEA
		_: 
			return SOCIAL_EVT_CONFUSION
			
func get_occ_ev_texture(ev: StatusManager.EventType) -> Texture2D: 
	match ev: 
		StatusManager.EventType.TimeEv: 
			return SOCIAL_EVT_TIME
		StatusManager.EventType.ConfEv: 
			return SOCIAL_EVT_CONFUSION
		StatusManager.EventType.EnerEv: 
			return SOCIAL_EVT_ENERGY
		_: 
			return SOCIAL_EVT_CONFUSION
func get_social_btn_texture(soc_type: SocialButton.SocialButtonType) -> Texture2D: 
	if soc_type == SocialButton.SocialButtonType.Relationship: 
		return SOC_BTN_RELATION
	else: 
		return SOC_BTN_DISASTER
		
func load_finish_screen() -> void: 
	get_tree().change_scene_to_packed(FINISH_SCREEN)

func load_game_over_screen() -> void: 
	get_tree().change_scene_to_packed(GAME_OVER_SCREEB)
	
func load_main_screen() -> void: 
	get_tree().change_scene_to_packed(MAIN)

func load_title_screen() -> void: 
	get_tree().change_scene_to_packed(TITLE_SCREEN)
