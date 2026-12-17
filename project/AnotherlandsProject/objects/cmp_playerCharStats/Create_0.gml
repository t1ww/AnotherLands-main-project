/// @description > cmp_playerCharacterStats Create event
// > code here
// Inherit the parent event
event_inherited();

/// RPG STATS
// Vit
self [$ "health"]  ??= 1;
self [$ "defense"] ??= 1;

// Dmg
self [$ "melee_damage"] ??= 1;
self [$ "range_damage"] ??= 1;
self [$ "magic_damage"] ??= 1;

// Dex
self [$ "speed"] ??= 1;
self [$ "jump_power"] ??= 1;
self [$ "low_gravity"] ??= 1;

// Wit
self [$ "luck"]  ??= 1;
self [$ "reputation"] ??= 1;
