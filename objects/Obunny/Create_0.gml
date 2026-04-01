// Initialize motion vars for instances that don't inherit parent Create
if (!variable_instance_exists(id, "hsp")) {
    if (variable_instance_exists(id, "s")) hsp = s; else hsp = 0;
}
if (!variable_instance_exists(id, "vsp")) vsp = 0;
if (!variable_instance_exists(id, "grv")) grv = 1.11111111;
walksp = 4;
canjump = 0
