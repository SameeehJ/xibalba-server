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

## Pendiente

- Paso 2: hechizos (8 nuevos, posturas como hechizos, ajustados), runas, flechas en items.xml,
  `login.lua` que restaura posturas, `calculateBaseDamageHealing` en Lua.
- Wheel (`io_wheel.cpp`: aumentos nuevos) y aura de virtud del monk.
