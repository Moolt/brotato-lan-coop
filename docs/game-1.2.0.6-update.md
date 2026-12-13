# Update to Brotato 1.2.0.6

What changed for the mod between 1.2.0.1 and 1.2.0.6 (2026-12-13), found by diffing `Game/1.2.0.1/Decompiled` against `Game/1.2.0.6/Decompiled`: 123 scripts, 55 scenes and about 600 resources (mostly balancing). 20 of the 44 scripts the mod extended changed. The engine, ModLoader and autoloads are the same.

**No script broke:** release 2.0.0 still loads on 1.2.0.6 without parse errors (no changed signatures or missing files). The points below are silent differences between host and clients.

## Changed in the mod (protocol 27)
- [x] **DLC stat switches.** Curse and evolution can be switched off separately from their item set (`ProgressData.active_dlc_stats`, `is_curse_active()`, `is_evolution_active()`; `required_dlc_stat` on characters, weapons, items and wave groups). The host's apply to the session (`lobby_settings.dlc_stats`), the lobby leaves out what needs a switched-off one, and `RunBuilder` curses locked items only while curse is on.
- [x] **Sprites by background.** Fruit and crate sprites moved from `ZoneData` to `BackgroundData` (`RunData.current_background.get_zone_consumable_sprite`). Clients showed the base sprite, also before this update: `LanGame.get_zone_consumable`.
- [x] **Jumps** (`JumpAttackBehavior`) turn the sprite through `scale.x` instead of `flip_h`: event 30 carries that.
- [x] **Facing.** The enigmacursor and the carnivorous plants turn to their target (`should_turn_to_player_side`): snapshot flag 32 now covers every enemy with `mirror_sprite_with_movement` off.
- [x] **Sticky grenades** bounce off the walls, and with piercing fly on and leave a new grenade on each target. Event 36 and the `grenade_mine_projectile.gd` extension.
- [x] **Hungry hungry dinosaur** keeps its fruits over the run (in its effect) and grows with them: event 16.
- [x] **Meca and mutant fruit at the wave's end** can fly to a player by chance (`main._try_attract_evolution_fruit`): only the host rolls, clients get the attraction event also during the cleanup.
- [x] **Hit protection** in the HUD is read from the player every tick: clients count it down with each protected hit.
- [x] **Recently mutated items** (marked in the shop, and first in the new "sort by mutation"): vanilla's save leaves the list out, so it was lost with the wave-end run, also before this update. `RunBuilder` adds it to the run (`lan_recently_mutated`).
- [x] The brachiosaurus' second AnimationPlayer follows the enemy time factor.
- [x] No pause menu while a meca upgrade's effect is being chosen (as vanilla).

## Checked, no change needed
- Ban tokens gained every 4 waves (`RunData.on_wave_end`, `ban_token_last_gain_wave`): the host's wave-end run carries them.
- Mutation on equip, the tumor, better-tier mutations, weapon order after a meca upgrade: run in the solo shop and travel with `PlayerRunData`.
- `ZoneService.get_rand_pos(edge)`, new hole layouts, the dig sites' own container: the extensions pass them through.
- The brachiosaurus foot shoots and despawns itself (it used to die): projectile events and event 17.
- Evolved enemies charmed on death, bosses that always evolve above 30 evolution: host only, shown through the existing flags.
- `InputService` now shows the mouse in coop by itself; `LanNet._input` stays (it also reports the local input type).
