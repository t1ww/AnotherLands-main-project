/// @description > p_interactable create event
// > code here
focused = false; // being focused by mouse
key_interact = "E";

/// Function to run when interact
on_interact = function() {
	show_error("Interacted but on_interact not set.", false);
};
