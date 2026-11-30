/// @description > placeholder for player's spawn point

if !instance_exists(obj_playerController) {exit;}
if(spawn_id == cont_game.spawn_id){
	var _p = obj_playerController.__.character.instance ?? null;
	if(_p != null) _p.set_pos(x,y);
}
// clear instances
instance_destroy();