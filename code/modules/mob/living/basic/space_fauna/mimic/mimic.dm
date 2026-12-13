/**
 * ## Alien Mimic
 */
/mob/living/basic/alien_mimic
	name = "mimic"
	real_name = "mimic"
	faction = list("aliens")
	icon = 'icons/mob/basic/mimic.dmi'
	icon_state = "mimic"
	icon_living = "mimic"
	icon_dead = "mimic_dead"
	mob_biotypes = MOB_ORGANIC | MOB_BEAST
	maxHealth = 125
	health = 125

	attack_sound = 'sound/mobs/non-humanoids/mimic/mimicattack.ogg'
	melee_damage_lower = 7
	melee_damage_upper = 7
	melee_attack_cooldown = 1 SECONDS
	melee_damage_type = BRUTE
	obj_damage = 20
	lighting_cutoff = LIGHTING_CUTOFF_MEDIUM
	mob_size = MOB_SIZE_SMALL

	habitable_atmos = list("min_oxy" = 0, "max_oxy" = 0, "min_plas" = 0, "max_plas" = 0, "min_co2" = 0, "max_co2" = 0, "min_n2" = 0, "max_n2" = 0)
	minimum_survivable_temperature = TCMB
	maximum_survivable_temperature = T0C + 40

	initial_language_holder = /datum/language_holder/mimic
	attack_verb_continuous = "smothers"
	attack_verb_simple = "smother"
	friendly_verb_continuous = "squeezes"
	friendly_verb_simple = "squeeze"

/mob/living/basic/alien_mimic/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_VENTCRAWLER_ALWAYS, INNATE_TRAIT)
