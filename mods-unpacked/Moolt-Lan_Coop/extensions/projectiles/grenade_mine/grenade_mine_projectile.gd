extends "res://projectiles/grenade_mine/grenade_mine_projectile.gd"

# Sticky grenades in a LAN session (net/wave_sync.gd). A grenade sticks to the first target it
# touches; with piercing it flies on and leaves a new grenade on the target. Only the host decides
# that: a client's copy would stick to whatever its puppets are near, and doesn't know the piercing.
# The host reports each fuse (EVENT_GRENADE_FUSE: where, on what, how long), and the explosion
# comes as its own event. LanGame comes from the projectile.gd extension.


func _try_stick_to_touched_target() -> void :
	if LanGame.is_wave_client():
		return
	._try_stick_to_touched_target()


func _start_fuse() -> void :
	._start_fuse()
	var wave_sync = LanGame.get_wave_sync()
	if wave_sync != null and wave_sync.is_host:
		wave_sync.on_grenade_fuse(self)


# Client: the host's grenade stuck to target (null: it lies on the ground).
func lan_apply_fuse(pos: Vector2, target: Node2D, offset: Vector2, fuse: float) -> void :
	global_position = pos
	_stuck_target = target
	_stick_offset = offset
	_start_fuse()
	_fuse = fuse


# Client: the host's grenade is gone. Vanilla's stop() only starts the fuse, so it runs out now.
func lan_end() -> void :
	if _state == State.FLYING:
		_start_fuse()
	_fuse = 0.0
