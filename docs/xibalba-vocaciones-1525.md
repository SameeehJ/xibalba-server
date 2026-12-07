# Xibalba: ajustes de vocaciones 15.25 (rama `vocaciones-1525`)

Port del motor de Crystal Server #788 ("Game Protocol 15.25 with Vocation Balancing") adaptado a Canary.
Rama de prueba: la VPS sigue con Canary oficial hasta que se cambie su `.env`.

## Paso 1: motor (este cambio)

- Posturas (`Stance_t`): Protector/Blood Rage (knight), Divine Defiance/Sharpshooter (paladin),
  Sap Strength/Expose Weakness y Master of Flames/Thunder/Decay (sorcerer), Shared Conservation/
  Elemental Synthesis (druid). Lua: `player:getStance()`, `setStance()`, `getElementalStance()`,
  `setElementalStance()` (se guardan en KV `stance`). Paquete 0xC1/0x02 con la lista de posturas.
- `spell:basePower(n)` llega como ultimo argumento a los callbacks de formula; `spell:needPosition(bool)`.
- Formula de nivel `getBaseDamageHealing(level)` para `COMBAT_FORMULA_LEVELMAGIC`.
- Sin modos de combate: siempre ataque, +20% de ataque, escudos +30% y spellbooks +60% de defensa.
- Mitigacion: arma de una mano suma toda su defensa, gemas 20/22/24/30%, monstruos x1.5 (tope 45),
  sin factor de modo de combate.
- Mana Buffer (sorcerer/druid), energy ring 2 de mana por dano, Divine Defiance (esquiva 15% a distancia,
  magic level sagrado/curacion), Elemental Synthesis, Battle Healing, Blessing of the Grove (curas criticas),
  Gift of Life tambien da mana, Healing Link 25%, Combat Mastery nuevo, Focus Mastery -2 s.
- Charms ofensivos solo en el objetivo principal.
- Flechas de area: tipos de disparo shatterstorm/firestorm/terrastorm/froststorm/thunderstormarrow.

## Paso 2: hechizos y datos

- Hechizos nuevos: Shield Bash, Shield Slam (knight), Divine Barrage, Ethereal Barrage (paladin),
  Death Echo (sorcerer), Forked Glacier, Forked Thorns (druid), Thousand Fist Blows (monk, al estilo
  de los hechizos de monk de Canary).
- Posturas como hechizos: Protector, Blood Rage, Sharpshooter, Divine Defiance, Aura of Sapped
  Strength, Aura of Exposed Weakness, Master of Flames/Thunder/Decay, Shared Conservation,
  Elemental Synthesis. `login.lua` las restaura.
- Hechizos y runas ajustados con `spell:basePower` y las formulas nuevas de `register_spells.lua`
  (`calculateBaseDamageHealing`, `calculateMagicSpellDamage`, `calculateHealingSpellDamage`, ...).
  La ultimate healing rune ya no se usa en otros personajes.
- Flechas de area (items 53168-53172) con su script en `data/scripts/weapons/scripts`.
- Los hechizos de monk se quedan como en Canary (su sistema de monk es distinto al de Crystal).

## Pendiente

- Wheel (`io_wheel.cpp`: aumentos de los hechizos nuevos) y aura de virtud del monk en party.
- Divine Grenade con modos de mira.
