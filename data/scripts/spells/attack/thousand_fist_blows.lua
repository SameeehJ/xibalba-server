-- Thousand Fist Blows (monk, 15.25 Vocation Adjustments). Portado de Crystal Server #788 al estilo
-- de los hechizos de monk de Canary: area alrededor de la casilla elegida (mira/cursor) o del
-- objetivo, dano fisico (Canary convierte al elemento del arma del monk) y "builder" de harmony.

local SPELL_BASE_POWER = 62

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 326)
combat:setParameter(COMBAT_PARAM_BLOCKARMOR, 1)
combat:setParameter(COMBAT_PARAM_USECHARGES, 1)
combat:setArea(createCombatArea(AREA_CIRCLE3X3))

function onGetFormulaValues(player, skill, attack, factor)
	local damageHealing = player:calculateFlatDamageHealing()

	local damage = SPELL_BASE_POWER * (skill / 100) * (attack / 10) + damageHealing

	local min = damage - (damage / 10)
	local max = damage + (damage / 10)

	return min, max -- mismo signo que los demas hechizos de monk de Canary (double_jab)
end

combat:setCallback(CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local spell = Spell("instant")

function spell.onCastSpell(creature, var)
	return combat:execute(creature, var)
end

spell:group("attack")
spell:id(301)
spell:name("Thousand Fist Blows")
spell:words("exori mas amp pug")
spell:castSound(SOUND_EFFECT_TYPE_SPELL_BRUTAL_STRIKE)
spell:level(120)
spell:mana(145)
spell:basePower(SPELL_BASE_POWER)
spell:isPremium(true)
spell:isAggressive(true)
spell:range(7)
spell:needPosition(true)
spell:blockWalls(true)
spell:needLearn(false)
spell:cooldown(12 * 1000)
spell:groupCooldown(2 * 1000)

spell:monkSpellType(MonkSpell_Builder)
spell:vocation("monk;true", "exalted monk;true")
spell:register()
