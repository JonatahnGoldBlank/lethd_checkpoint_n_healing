/// @param _text_id
function Scr_game_text(_text_id){
	switch(_text_id){
		
		case "intro_seq_1":
		Scr_text("For a long time now, Rosette's ice cream parlor had served ice cream for the town's people, bringing peace and harmony to the world.");
		break;
		case "intro_seq_2":
		Scr_text("But, alas! \nMisfortune is at hand!");
		break;
		case "intro_seq_3":
		Scr_text("For it appears that a strange foce has taken over her ice cream parlor...");
		break;
		case "intro_seq_4":
		Scr_text("Now it is only a matter of time until the ice cream inside the shop will be forever lost.");
		break;
		case "intro_seq_5":
		Scr_text("And with it, the fuel that gives people energy and joy.");
		break;
		case "intro_seq_6":
		Scr_text("Do you think you could help Rosette find the explanation for this strange occurence?");
		break;
		case "intro_seq_7":
		Scr_text("And, maybe, restore the lives of the town's people?")
		break;
		
		case "npc1":
		
		Scr_text("Hello traveler");
		Scr_text("What made you come into this desserted land?");
		Scr_text("I am squiggly");
		Scr_text("I am shrunk");
		Scr_text("I am going away slowly");
		Scr_text("...");
		Scr_text("...");
		Scr_text("I am BACK!!");
		Scr_option("No", "npc1 no");
		Scr_option("Yeah", "npc1 yes");
		break;
		
		case "npc1 no":
		//instance_create_depth(x, y, 0, Obj_whyte);
		Scr_text("oh man");
		break;
		
		case "npc1 yes":
		Scr_text("whooza!!");
		break;
		
		case "icy intro whooza":
		Scr_text("Whooza!", "icy");
		Scr_text("Did somebody order ice cream?", "icy");
		Scr_text("You...?", "icy");
		Scr_text("I don't remember seeing any...", "icy");
//		Scr_text("Actually,");
		Scr_text("Wait -", "icy");
//		Scr_text("I'm getting ahead of myself!");
//		Scr_text("Who am I?");
		Scr_text("Allow me to introduce myself.", "icy");
		Scr_text("I'm Icy.", "icy");
		Scr_text("Icy the ice cream!", "icy");
		Scr_text("You can see the - well... ice cream right there!", "icy"); //point to broken door icecream box
//		Scr_text("You know what?");
		Scr_text("...Never mind", "icy");
		Scr_text("Welcome to my new -", "icy");
		Scr_text("How will I call it... Facility.", "icy");
//		Scr_text("Facilty.");
//		Scr_text("I know, I know,");
		Scr_text("I know, I know, it doesn't look quit finished yet, but it is getting close.", "icy");
		Scr_text("After all, it wasn't meant to be seen right now.", "icy");
		Scr_text("...", "icy");
		Scr_text("Hmm, what you say?", "icy");
		Scr_text("Your ice cream shop?", "icy");
		Scr_text("Well, I am truly sorry but it's under a new supervision,", "icy");
		Scr_text("and the rules state you are not part of it.", "icy");
//		Scr_text("Anyhow,");
		//scene goes here
		Scr_text("Oh! I got a message on my new Icy phone. Sorry for the interuption.", "icy");
		Scr_text("Well, it was very nice meeting you, but I important 'me' stuff I need to do.", "icy");
		Scr_text("No Worries worry though, we'll continue the proccess of your elimination in another time.", "icy")
		Scr_text("See you around!", "icy");
//		Scr_text("But for the meantime, I think there's something you could to get yourself familiar.");
//		Scr_text("But for the meantime, I think there could be something you could do.");
//		Scr_text("make yourself at home.");
		break;
		
		case "box puzzle - 1 0 5":
		Scr_text("Today's special: strawberry, lemon & chocolate.");
		break;
		
		case "spoon clue":
		Scr_text("Going through the spoons' domain, so I see...");
		Scr_text("But worry not. These teaspoons can appear mighty at first, but their leader may be forgiving.");
		Scr_text("In fact, bowing in tandem with the teaspoons' leader 3 times will grant you mercy.");
		Scr_text("How do I know it works? I have tried it myself once of course. Now, it has become a little hard to move.");
		Scr_text("You could say, I'm grounded! Eh eh eh... \nI like a good laugh.");
		break;
		
		case "ovie npc":
		Scr_text("Really nothing important to say...");
		//Scr_text("This! is a test ... ddg ... !!");
		break;
		
		case "savvy wall fl1":
		Scr_text("Blue strawberries, swirly vanilla, mango and a new potato flavor.");	
		Scr_text("So, what is it going to be?");
		break;
		
		case "janitor f1 puzzle not solved":
		Scr_text("Hello there! I got my key lost up there.");
		Scr_text("I suppose if you'll clear the path the key will swiftly fall down.");
		break;
		
		case "janitor f1 puzzle solved":
		Scr_text("Thank you for returning my key to me.");
		Scr_text("It opens rooms for the staff.");
		Scr_text("Well, take the key. After all, you are staff.");
		Scr_text("*The janitor's key has been obtained.");
		break;
		
		case "janitor door f1 locked":
		Scr_text("The door is locked. It says:''Staff only!!!'' (But you ARE staff...)");
		break;
		
		case "janitor door f1 unlocked":
		Scr_text("You used the key. It broke inside the lock.");
		break;
	}
}