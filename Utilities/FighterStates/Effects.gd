class_name Effects

enum Types {
	#	buffs
	DAMAGE_BUFF = 0,
	DEFENSE_BUFF = 1,
	LIFE_STEAL = 2,
	PROGRESSIVE_HEAL = 3,
	
	#	debuffs
	DEBUFF_STRENGTH = 4,
	DEBUFF_DEFENSE = 5,
	ROUND_PASS = 6,
	
	#	specific
	SHIELD,
	STONE_GLOVES,
}

enum Specific{
	
}

enum Buffs { #Enum que definem os tipos de Buffs
	DAMAGE_BUFF = 0, 
	DEFENSE_BUFF = 1, 
	HEAL = 2, 
	LIFE_STEAL = 3, 
	SHIELD = 4, 
	STONE_GLOVES = 5,
}

enum Debuffs { #Enum que define os tipos de Debuffs
	DEBUFF_DAMAGE = 0, 
	DEBUFF_DEFENSE = 1, 
	ROUND_PASS = 2, 
	LAST_TO_ATTACK = 3,
}
