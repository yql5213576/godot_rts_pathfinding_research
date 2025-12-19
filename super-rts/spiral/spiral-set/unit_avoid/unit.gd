extends CharacterBody2D


var unit="tank"
func push_self(ray_pos):
	$Sprite.look_at(ray_pos)
	translate((-(ray_pos-self.global_position)).normalized()*2)
	
func push_self_ray(ray_pos):
	print("sin:",str((ray_pos-self.global_position).y/(sqrt(((ray_pos-self.global_position)*(ray_pos-self.global_position)).x+((ray_pos-self.global_position)*(ray_pos-self.global_position)).y))))
	print("cos:",str((ray_pos-self.global_position).x/(sqrt(((ray_pos-self.global_position)*(ray_pos-self.global_position)).x+((ray_pos-self.global_position)*(ray_pos-self.global_position)).y))))
	var sin_num=(ray_pos-self.global_position).y/(sqrt(((ray_pos-self.global_position)*(ray_pos-self.global_position)).x+((ray_pos-self.global_position)*(ray_pos-self.global_position)).y))
	var cos_num=(ray_pos-self.global_position).x/(sqrt(((ray_pos-self.global_position)*(ray_pos-self.global_position)).x+((ray_pos-self.global_position)*(ray_pos-self.global_position)).y))
	
	if sin_num>=0:
		translate((self.global_position.direction_to($rot/r.global_position)).normalized()*2)
	if sin_num<0:
		translate((self.global_position.direction_to($rot/l.global_position)).normalized()*2)

	if cos_num>=0:
		translate((self.global_position.direction_to($rot/f.global_position)).normalized()*2)
	if cos_num<0:
		translate((self.global_position.direction_to($rot/b.global_position)).normalized()*2)
