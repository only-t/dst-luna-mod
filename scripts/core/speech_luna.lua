--[[
	--- This is Wilson's speech file for Don't Starve Together ---
	Write your character's lines here.
	If you want to use another speech file as a base, or use a more up-to-date version, get them from data\databundles\scripts.zip\scripts\
	
	If you want to use quotation marks in a quote, put a \ before it.
	Example:
	"Like \"this\"."
]]
return {
	ACTIONFAIL =
	{
        REPAIR =
        {
            WRONGPIECE = "I'm starting to get anxious, can someone fix this for me?",
        },
        BUILD =
        {
            MOUNTED = "Maybe if I stretch my arm a little further...",
            HASPET = "NOOOOO, I want MORE!!",
        },
		SHAVE =
		{
			AWAKEBEEFALO = "I don't want to have to wait until morning!",
			GENERIC = "ugh, I'm sure your fur would look beautiful if you let me cut it...",
			NOBITS = "I think it would look better if you let me cut it a little more...",
            REFUSE = "only_used_by_woodie",
		},
		STORE =
		{
			GENERIC = "Are you serious that it's already full?",
			NOTALLOWED = "Why can't I put this in there?",
			INUSE = "PLEASE LET ME USE THIS!!",
            NOTMASTERCHEF = "I don't know how to do this properly...",
		},
        CONSTRUCT =
        {
            INUSE = "awww...",
            NOTALLOWED = "come on!! it would be such a cool decoration to put this there",
            EMPTY = "hmmm I need something to be able to build this",
            MISMATCH = "What did I do wrong this time?",
        },
		RUMMAGE =
		{	
			GENERIC = "Why can't I do anything right?",
			INUSE = "Eww this is a mess",
            NOTMASTERCHEF = "I don't know how to do this properly...",
		},
		UNLOCK =
        {
        	WRONGKEY = "why can't I do anything right?",
        },
		USEKLAUSSACKKEY =
        {
        	WRONGKEY = "hmm I really thought I would be right..",
        	KLAUS = "OMG IM SO SCARED, PLEASE GO AWAY!",
			QUAGMIRE_WRONGKEY = "hmm it must be another key...",
        },
		ACTIVATE = 
		{
			LOCKED_GATE = "PLEASE. OPEN. I need to enter in there!!",
		},
        COOK =
        {
            GENERIC = "I don't think I'll be able to cook right now",
            INUSE = "I wish I could cook now... but that's OKAY!! I'll wait..",
            TOOFAR = "OH MY GOD, I can't reach!!! I'm HUNGRY!!!",
        },
        
        --warly specific action
		DISMANTLE =
		{
			COOKING = "only_used_by_warly",
			INUSE = "only_used_by_warly",
			NOTEMPTY = "only_used_by_warly",
        },
        FISH_OCEAN =
		{
			TOODEEP = "Hmm, I think I'm doing something wrong, I don't know ANYTHING about fishing",
		},
        --wickerbottom specific action
        READ =
        {
            GENERIC = "only_used_by_wickerbottom",
            NOBIRDS = "only_used_by_wickerbottom"
        },

        GIVE =
        {
            GENERIC = "I don't think I'm doing this the right way.",
            DEAD = "Please, tell me you will get this when you be alive..",
            SLEEPING = "awww.. I have to wait for them to wake up.",
            BUSY = "Sorry, can you give me your attention for a minute?",
            ABIGAILHEART = "I'm sorry... I really wish I could help, I'll try to find another way, I promise",
            GHOSTHEART = "It would be cool if it worked..",
            NOTGEM = "What a shame, I think it would look nice there",
            WRONGGEM = "I think it's some other gem..",
            NOTSTAFF = "This doesn't look like a staff.",
            MUSHROOMFARM_NEEDSSHROOM = "Looks like she's begging for a mushroom!",
            MUSHROOMFARM_NEEDSLOG = "A living log would fit right in there",
            SLOTFULL = "I don't think that fits there",
            FOODFULL = "There is already too much food there",
            NOTDISH = "PLEASE, this is not edible.",
            DUPLICATE = "I already knew that before, but thank you.",
            NOTSCULPTABLE = "I can't be creative enough to turn this into a sculpture, sorry.",
            NOTATRIUMKEY = "This doesn't fit there, I don't know whether to be happy or terrified.",
            CANTSHADOWREVIVE = "why can't I revive you?...",
            WRONGSHADOWFORM = "This doesn't appear to be mounted correctly.",
            NOMOON = "I can't see the moon from here",
			PIGKINGGAME_MESSY = "My god this is a mess, can someone help me clean it up?",
			PIGKINGGAME_DANGER = "I don't feel safe doing this right now..",
			PIGKINGGAME_TOOLATE = "Ah... I took too long..",
        },
        GIVETOPLAYER =
        {
            FULL = "Oh... I'm sorry, I really wanted to give you this..",
            DEAD = "Please, tell me you will get this when you be alive..",
            SLEEPING = "awww.. I have to wait for them to wake up.",
            BUSY = "Please... Can you give me some attention?",
        },
        GIVEALLTOPLAYER =
        {
            FULL = "Oh... I'm sorry, I really wanted to give you this..",
            DEAD = "Please, tell me you will get this when you be alive..",
            SLEEPING = "awww.. I have to wait for them to wake up.",
            BUSY = "Please... Can you give me some attention?",
        },
        WRITE =
        {
            GENERIC = "Will I finally be able to write my stories?",
            INUSE = "okay... I would probably lose motivation..",
        },
        DRAW =
        {
            NOIMAGE = "I would like to have some reference.",
        },
        CHANGEIN =
        {
            GENERIC = "I think I like how it looks",
            BURNING = "I think mewzinho doesn't like the clothes I put",
            INUSE = "awww I wanted to put more things..",
        },
        ATTUNE =
        {
            NOHEALTH = "I think doing that would kill me",
        },
        MOUNT =
        {
            TARGETINCOMBAT = "I don't want to bother her, she seems angry",
            INUSE = "awww.. I thought we were best friends",
        },
        SADDLE =
        {
            TARGETINCOMBAT = "she is too mad to let me do this",
        },
        TEACH =
        {
            --Recipes/Teacher
            KNOWN = "Oh, I already knew how to do that, but thank you.",
            CANTLEARN = "I think I need to study this better, I can't understand anything.",

            --MapRecorder/MapExplorer
            WRONGWORLD = "I don't know where this place is",
        },
        WRAPBUNDLE =
        {
            EMPTY = "I want to keep ALL my things in there!",
        },
        PICKUP =
        {
			RESTRICTION = "awww I thought I would know how to use this..",
			INUSE = "I really needed to use this now... but that's okay! I can.. wait.. again.",
        },
        SLAUGHTER =
        {
            TOOFAR = "I can't do this from so far away, I'm glad about that",
        },
        REPLATE =
        {
            MISMATCH = "I don't think it should be that kind of dish", 
            SAMEDISH = "I only need one of these, but thank you!", 
        },
        SAIL =
        {
        	REPAIR = "uhh seriously? I really thought there would be something else to fix.",
        },
        ROW_FAIL =
        {
            BAD_TIMING0 = "Sorry, I think it's too early",
            BAD_TIMING1 = "hmm.. okay.. I guess.. I can try again!",
            BAD_TIMING2 = "Why am I so USELESS.",
        },
        LOWER_SAIL_FAIL =
        {
            "oopsie!",
            "I'm scared, the boat isn't slowing down",
            "PLEASE CAN SOMEONE HELP ME? I DON'T WANT TO DIE HERE!",
        },
        BATHBOMB =
        {
            GLASSED = "sorry, i can't do that!",
            ALREADY_BOMBED = "I don't think it makes sense to do this again",
        },
	},
	ACTIONFAIL_GENERIC = "sorry, I'm really trying...",
	ANNOUNCE_BOAT_LEAK = "I don't think it should be leaking so much water... I hope Wheelson isn't around here.",
	ANNOUNCE_BOAT_SINK = "PLEASE SOMEONE HELP ME!! I DON'T WANT TO DROWN!",
	ANNOUNCE_DIG_DISEASE_WARNING = "I don't know if it's really getting better, but it seems that way.",
	ANNOUNCE_PICK_DISEASE_WARNING = "hmm.. I don't think it should be like this.. my god that smell is horrible too.",
	ANNOUNCE_ADVENTUREFAIL = "Ah... I didn't do well, sorry, maybe if I try again I can do better",
    ANNOUNCE_MOUNT_LOWHEALTH = "Please be careful, I don't want you to get hurt anymore...",

    --waxwell and wickerbottom specific strings
    ANNOUNCE_TOOMANYBIRDS = "only_used_by_waxwell_and_wicker",
    ANNOUNCE_WAYTOOMANYBIRDS = "only_used_by_waxwell_and_wicker",

    --wolfgang specific
    ANNOUNCE_NORMALTOMIGHTY = "only_used_by_wolfang",
    ANNOUNCE_NORMALTOWIMPY = "only_used_by_wolfang",
    ANNOUNCE_WIMPYTONORMAL = "only_used_by_wolfang",
    ANNOUNCE_MIGHTYTONORMAL = "only_used_by_wolfang",

	ANNOUNCE_BEES = "YOU BEES ROCK!",
	ANNOUNCE_BOOMERANG = "ouch! I'm not good at these things.",
	ANNOUNCE_CHARLIE = "What? I think i saw something scary!",
	ANNOUNCE_CHARLIE_ATTACK = "OUCH! WHAT WAS THAT?! THIS HURTS!",
	ANNOUNCE_CHARLIE_MISSED = "only_used_by_winona", --winona specific 
	ANNOUNCE_COLD = "brrr! where can I get a blanket?",
	ANNOUNCE_HOT = "I feel... like I'm going to melt... and turn into a melted bunny ice cream!... I don't think this is as cool as I imagined..",
	ANNOUNCE_CRAFTING_FAIL = "I thought I had gotten everything I needed..",
	ANNOUNCE_DEERCLOPS = "I heard a scary sound... I hope it's just my imagination.",
	ANNOUNCE_CAVEIN = "Where did I put my helmet? I don't want to get hit by a rock!!",
	ANNOUNCE_ANTLION_SINKHOLE = 
	{
		"Couldn't you wait a little longer??",
		"CAN YOU WAIT UNTIL I LEAVE THE BASE AT LEAST?",
		"ugh.. I'll come and pay you a visit after you're done with this!!",
	},
	ANNOUNCE_ANTLION_TRIBUTE =
	{
        "just get this now and give me the blueprints, please.",
        "catch it faster!",
        "fine, get it now and stop breaking my base.",
	},
	ANNOUNCE_SACREDCHEST_YES = "Please don't bring any spiders!",
	ANNOUNCE_SACREDCHEST_NO = "NOOOOO! NO SPIDERS!!",
    ANNOUNCE_DUSK = "I think it's better if I prepare myself soon, I don't want to be left in the dark..",
    
    --wx-78 specific
    ANNOUNCE_CHARGE = "only_used_by_wx78",
	ANNOUNCE_DISCHARGE = "only_used_by_wx78",

	ANNOUNCE_EAT =
	{
		GENERIC = "Nham! love this!",
		PAINFUL = "eugh... this hurts.. my stomach..",
		SPOILED = "My god this was HORRIBLE, why did I even try to eat it?",
		STALE = "hmm, this wasn't so good, but it's edible",
		INVALID = "I'm not going to eat that.",
        YUCKY = "I will NEVER eat this",
        
        --Warly specific ANNOUNCE_EAT strings
		COOKED = "only_used_by_warly",
		DRIED = "only_used_by_warly",
        PREPARED = "only_used_by_warly",
        RAW = "only_used_by_warly",
		SAME_OLD_1 = "only_used_by_warly",
		SAME_OLD_2 = "only_used_by_warly",
		SAME_OLD_3 = "only_used_by_warly",
		SAME_OLD_4 = "only_used_by_warly",
        SAME_OLD_5 = "only_used_by_warly",
		TASTY = "only_used_by_warly",
    },
    
    ANNOUNCE_ENCUMBERED =
    {
        "this... is no job... for a magical bunnygirl...",
        "IT'S.. HURTING! CAN SOMEONE.. HELP ME?",
        "huff... I... am not strong enough... for this...",
        "Isn't... there someone else.... who can do this... for me?",
        "I'm going... to get CRUSHED... if I don't... let go.. of this soon...",
        "Don't look... at me... while I... do this, I.. must look... TERRIBLE",
        "*CRYING...*",
        "Is.. no one... going to come... and help me?",
        "I... hate having... to do this...",
    },
    ANNOUNCE_ATRIUM_DESTABILIZING = 
    {
		"I'm scared! I don't think I should be here!!",
		"Can someone tell me everything is okay? please!",
		"I don't think I should be here!",
	},
    ANNOUNCE_RUINS_RESET = "great... the entire ruins reset...",
    ANNOUNCE_SNARED = "LET ME OUT, THIS HURTS!",
    ANNOUNCE_REPELLED = "OW! I can't get in!",
	ANNOUNCE_ENTER_DARK = "I don't think I should go so far into the dark.",
	ANNOUNCE_ENTER_LIGHT = "Phew! I was scared.",
	ANNOUNCE_FREEDOM = "I'm free! up to a certain point...",
	ANNOUNCE_HIGHRESEARCH = "I think I learned a lot, I hope I'm useful now!",
	ANNOUNCE_HOUNDS = "I heard hounds? Can someone help me?",
	ANNOUNCE_WORMS = "I felt the ground trembling, it is the worms again?",
	ANNOUNCE_HUNGRY = "I should eat something... BUT NOT MEAT!",
	ANNOUNCE_HUNT_BEAST_NEARBY = "I think some little animal passed by here, I should follow and say hi!",
	ANNOUNCE_HUNT_LOST_TRAIL = "Awww I lost track, I wonder if the little animal is still around?",
	ANNOUNCE_HUNT_LOST_TRAIL_SPRING = "Aww... I lost the track again, the ground is so wet, it's hard to know where to go...",
	ANNOUNCE_INV_FULL = "I really wish I could take this.. but I'm so full of stuff.",
	ANNOUNCE_KNOCKEDOUT = "oh... what a headache",
	ANNOUNCE_LOWRESEARCH = "I thought there would be something more useful in this..",
	ANNOUNCE_MOSQUITOS = "I HATE the sound of these things, GET AWAY FROM ME!",
    ANNOUNCE_NOWARDROBEONFIRE = "Aww, did mewzuw burn the wardrobe again? Did they not like my clothes?",
    ANNOUNCE_NODANGERGIFT = "I don't feel safe to focus on the present right now, sorry",
    ANNOUNCE_NOMOUNTEDGIFT = "I don't know why, but I can't open it while I'm up here, it must be some strange gameplay mechanic from Klei.",
	ANNOUNCE_NODANGERSLEEP = "I can't sleep now, I'm so anxious! I'm sure there's something nearby.",
	ANNOUNCE_NODAYSLEEP = "I'm not sleepy now.",
	ANNOUNCE_NODAYSLEEP_CAVE = "I didn't want to sleep now.",
	ANNOUNCE_NOHUNGERSLEEP = "I'm so hungry! I can't sleep now.. can someone bring me a vegetarian sandwich?",
	ANNOUNCE_NOSLEEPONFIRE = "OUCH! OUCH! IT'S BURNING!",
	ANNOUNCE_NODANGERSIESTA = "what's the name of this again? Anyway, it doesn't matter, I won't be able to sleep now, I'm sure something is nearby.",
	ANNOUNCE_NONIGHTSIESTA = "I don't know why I can't sleep there, it must be because of the name!",
	ANNOUNCE_NONIGHTSIESTA_CAVE = "I'm not going to remember the name of this, right? But I'm definitely not sure about using it right now...",
	ANNOUNCE_NOHUNGERSIESTA = "what's the na- ouch... I'm so hungry.... I'm going to find something to eat before I go in there.",
	ANNOUNCE_NODANGERAFK = "I don't think I should stay still now...",
	ANNOUNCE_NO_TRAP = "I won't do anything bad to you, I promise!",
	ANNOUNCE_PECKED = "OW! CAN YOU STOP? THIS HURT!",
	ANNOUNCE_QUAKE = "WHERE DID I PUT MY HELMET? I DON'T WANT TO GET HIT BY A ROCK!",
	ANNOUNCE_RESEARCH = "YAY! I didn't know how to do that yet!",
	ANNOUNCE_SHELTER = "Thank you tree! I don't know what I would do without you guys... like... I wouldn't even be able to breathe, right?",
	ANNOUNCE_THORNS = "OUCH! I thought you were friends!",
	ANNOUNCE_BURNT = "OW! OW! I DON'T WANT TO BECOME A MELTED RABBIT ICE CREAM... again...",
	ANNOUNCE_TORCH_OUT = "OH NO! I have some other light source, right? Where is it?",
	ANNOUNCE_THURIBLE_OUT = "I think it's been thuribly depleted..",
	ANNOUNCE_FAN_OUT = "I never thought I would use this, but now I miss it...",
    ANNOUNCE_COMPASS_OUT = "How did this compass lasted so little?",
	ANNOUNCE_TRAP_WENT_OFF = "where did you go? its okay, come here!",
	ANNOUNCE_UNIMPLEMENTED = "Hey! Where's my content?",
	ANNOUNCE_WORMHOLE = "hmm that looks extremely disgusting.. do I really need to go in there?",
	ANNOUNCE_TOWNPORTALTELEPORT = "I'm not sure what is that",
	ANNOUNCE_CANFIX = "\nI I don't think I can fix this.. but ill try...!",
	ANNOUNCE_ACCOMPLISHMENT = "I really don't know how to react.... but thank you... universe?",
	ANNOUNCE_ACCOMPLISHMENT_DONE = "I wish there was someone to celebrate with me....",	
	ANNOUNCE_INSUFFICIENTFERTILIZER = "wait a little, I'll get something to take care of you!",
	ANNOUNCE_TOOL_SLIP = "UGHH! I CAN'T DO ANYTHING WITH EVERYTHING WET LIKE THIS!!",
	ANNOUNCE_LIGHTNING_DAMAGE_AVOIDED = "MY GOD THAT WAS SO CLOSE.",
	ANNOUNCE_TOADESCAPING = "nooooo, don't go away.",
	ANNOUNCE_TOADESCAPED = "sorry, I thought you might like to spend time with me...",


	ANNOUNCE_DAMP = "I'm a little wet, I don't mind that much, but I better find something to protect me.",
	ANNOUNCE_WET = "hmm, I should go dry off.",
	ANNOUNCE_WETTER = "brr! it's cold! I should dry myself!",
	ANNOUNCE_SOAKED = "brrr! I think Wheelson would hate me if he saw me like this... I'm going to dry myself off soon.",

	ANNOUNCE_WASHED_ASHORE = "cough! cough! ugh... I guess I'm lucky I'm not a chinchilla, at least...",

    ANNOUNCE_DESPAWN = "NOOO! Please! just more five minutes!",
	ANNOUNCE_BECOMEGHOST = "BUUU!!",
	ANNOUNCE_GHOSTDRAIN = "I get really scared with these ghosts around... I'll do something to help you!",
	ANNOUNCE_PETRIFED_TREES = "I think I heard trees crying... was it my imagination?",
	ANNOUNCE_KLAUS_ENRAGE = "Ook. rollback? yes.",
	ANNOUNCE_KLAUS_UNCHAINED = "Put this thing away from me!!",
	ANNOUNCE_KLAUS_CALLFORHELP = "Ugh.. you can't fight alone?",
	
	ANNOUNCE_TALK_TO_PLANTS =
	{
        "Hi! how are you guys today?",
        "It is everything okay? tell me if i am doing something wrong.",
	    "Hello! Would you like to talk about your day?",
        "You are looking really good today!",
        "Hi! do you need something else?",
	},

	ANNOUNCE_MOONALTAR_MINE =
	{
		GLASS_MED = "is something in there?",
		GLASS_LOW = "Calm down, I'm trying to help you!",
		GLASS_REVEAL = "GOT IT! BE FREE!",
		IDOL_MED = "is something in there?",
		IDOL_LOW = "Calm down, I'm trying to help you!",
		IDOL_REVEAL = "GOT IT! BE FREE!",
		SEED_MED = "is something in there?",
		SEED_LOW = "Calm down, I'm trying to help you!",
		SEED_REVEAL = "GOT IT! BE FREE!",
	},

    --hallowed nights
    ANNOUNCE_SPOOKED = "MY GOD! WHAT WAS THAT? CAN SOMEONE HUG ME? I'M SCARED! NO. I'M NOT TALKING ABOUT THAT!",
	ANNOUNCE_BRAVERY_POTION = "I'm not scared anymore, for some reason..",
	ANNOUNCE_MOONPOTION_FAILED = "what did i do wrong?",

    --lavaarena event
    ANNOUNCE_REVIVING_CORPSE = "Please.. let me try to help you.",
    ANNOUNCE_REVIVED_OTHER_CORPSE = "I think it worked! Do you feel better?!",
    ANNOUNCE_REVIVED_FROM_CORPSE = "Ugh.. What happened? oh.. yeah.. thank you.. ",

    ANNOUNCE_FLARE_SEEN = "It was probably Wheelson, right?",
    ANNOUNCE_OCEAN_SILHOUETTE_INCOMING = "OH NO! SOMETHING IS COMING, CAN SOMEONE HELP ME?",

    --willow specific
	ANNOUNCE_LIGHTFIRE =
	{
		"only_used_by_willow",
    },

    --winona specific
    ANNOUNCE_HUNGRY_SLOWBUILD = 
    {
	    "only_used_by_winona",
    },
    ANNOUNCE_HUNGRY_FASTBUILD = 
    {
	    "only_used_by_winona",
    },

    --wormwood specific
    ANNOUNCE_KILLEDPLANT = 
    {
        "only_used_by_wormwood",
    },
    ANNOUNCE_GROWPLANT = 
    {
        "only_used_by_wormwood",
    },
    ANNOUNCE_BLOOMING = 
    {
        "only_used_by_wormwood",
    },

    --wortox specfic
    ANNOUNCE_SOUL_EMPTY =
    {
        "only_used_by_wortox",
    },
    ANNOUNCE_SOUL_FEW =
    {
        "only_used_by_wortox",
    },
    ANNOUNCE_SOUL_MANY =
    {
        "only_used_by_wortox",
    },
    ANNOUNCE_SOUL_OVERLOAD =
    {
        "only_used_by_wortox",
    },

    --quagmire event
    QUAGMIRE_ANNOUNCE_NOTRECIPE = "I don't know how to do this, sorry.",
    QUAGMIRE_ANNOUNCE_MEALBURNT = "sorry, I'm really bad at this...",
    QUAGMIRE_ANNOUNCE_LOSE = "sorry... I... tried so hard...",
    QUAGMIRE_ANNOUNCE_WIN = "ok! let's get this over!",

    ANNOUNCE_ROYALTY =
    {
        "VOCÊ ARRASA MUITO! What? what was that?...",
        "DIDIVAS! Ugh.. what im saying?",
        "PISOU! it's... my slay queen personality?",
    },

    ANNOUNCE_ATTACH_BUFF_ELECTRICATTACK    = "Somehow this doesn't shock me, I'm actually in a lot more spirits than usual!",
    ANNOUNCE_ATTACH_BUFF_ATTACK            = "I really want to attack something! but I feel bad...",
    ANNOUNCE_ATTACH_BUFF_PLAYERABSORPTION  = "I think I'm safer this way!",
    ANNOUNCE_ATTACH_BUFF_WORKEFFECTIVENESS = "I feel much more productive, should I go draw something? Oh that's right, I don't have much reason to do that here..",
    ANNOUNCE_ATTACH_BUFF_MOISTUREIMMUNITY  = "I've never felt my hair and fur so soft and dry!",
    
    ANNOUNCE_DETACH_BUFF_ELECTRICATTACK    = "Oh, okay, the electricity is gone, and I'm not so excited anymore...",
    ANNOUNCE_DETACH_BUFF_ATTACK            = "Phew! I don't want to hurt anything anymore!",
    ANNOUNCE_DETACH_BUFF_PLAYERABSORPTION  = "I don't feel safe anymore... can someone hug me?",
    ANNOUNCE_DETACH_BUFF_WORKEFFECTIVENESS = "ugh.. I still wish I had the energy to do some things...",
    ANNOUNCE_DETACH_BUFF_MOISTUREIMMUNITY  = "awww.. my fur isn't soft anymore..",
    
    --Wurt announce strings
    ANNOUNCE_KINGCREATED = "only_used_by_wurt",
    ANNOUNCE_KINGDESTROYED = "only_used_by_wurt",
    ANNOUNCE_CANTBUILDHERE_THRONE = "only_used_by_wurt",
    ANNOUNCE_CANTBUILDHERE_HOUSE = "only_used_by_wurt",
    ANNOUNCE_CANTBUILDHERE_WATCHTOWER = "only_used_by_wurt",
    ANNOUNCE_READ_BOOK = 
    {
        BOOK_SLEEP = "only_used_by_wurt",
        BOOK_BIRDS = "only_used_by_wurt",
        BOOK_TENTACLES =  "only_used_by_wurt",
        BOOK_BRIMSTONE = "only_used_by_wurt",
        BOOK_GARDENING = "only_used_by_wurt",
    },

	BATTLECRY =
	{
		GENERIC = "Sorry!",
		PIG = "Grr.. come here!",
		PREY = "Sorry! but please make this easier for both of us...",
		SPIDER = "I DON'T EVEN WANT TO LOOK AT YOU!",
		SPIDER_WARRIOR = "AAH! YOU'RE EVEN MORE SCARY!",
		DEER = "sorry, you're so cute, but I need...",
	},
	COMBAT_QUIT =
	{
		GENERIC = "Phew.. thank goodness I didn't have to do that.",
		PIG = "Sorry wurt, i couldn't..",
		PREY = "phew... I would feel horrible for doing that...",
		SPIDER = "OK. IT'S OVER!",
		SPIDER_WARRIOR = "OK. IT'S OVER!",
	},
	DESCRIBE =
	{
		MULTIPLAYER_PORTAL = "I have no idea how it works, but i like the design at least.",
        MULTIPLAYER_PORTAL_MOONROCK = "It's so... pretty. But I definitely don't know how it works either.",
        MOONROCKIDOL = "It's very fancy, and it seems important!",
        CONSTRUCTION_PLANS = "I'm planning how I'm going to build this..",

        ANTLION =
        {
            GENERIC = "I don't like them, they not nice at all",
            VERYHAPPY = "I hope they leaves me alone now..",
            UNHAPPY = "PLEASE CALM DOWN! I DIDN'T DO ANYTHING!",
        },
        ANTLIONTRINKET = "hmm, they will probably like that...",
        SANDSPIKE = "that would definitely hurt like hell",
        SANDBLOCK = "HEY! CALM DOWN! You're very brave, aren't you?",
        GLASSSPIKE = "It's really pretty! I want to find a place to decorate with it!",
        GLASSBLOCK = "It's really pretty! I want to find a place to decorate with it!",
        ABIGAIL_FLOWER =
        {
            GENERIC ="It's beautiful! I have so many memories with you! Even if you don't remember me...",
            LONG = "It gets more and more beautiful! ",
            MEDIUM = "It's getting more and more alive!.. I didn't mean to say it that way... sorry..",
            SOON = "It's more beautiful than I imagined! But... ouch... it hurts my head to look at it..",
            HAUNTED_POCKET = "I wish I could spend time with you... but I can't..",
            HAUNTED_GROUND = "I really want to be able to help you in some way..",
        },

        BALLOONS_EMPTY = "why can't I use this? they are literally balloons....",
        BALLOON = "I love balloons! and these are definitely the cutest!",

        BERNIE_INACTIVE =
        {
            BROKEN = "Aww, mewzuw must have forgotten it here, I'll find something to fix it for you!",
            GENERIC = "He's so cute! I'd like to have one too..",
        },

        BERNIE_ACTIVE = "I love his little dance!",
        BERNIE_BIG = "He's definitely bigger than I imagined! But he's still a sweetheart",

        BOOK_BIRDS = "It would be cool to be able to fly like a bird.",
        BOOK_TENTACLES = "Maybe if I read enough I can get the Wurt ability?",
        BOOK_GARDENING = "I would love to be able to read this! I want to have a huge farm!",
        BOOK_SLEEP = "It makes me sleepy just seeing the size of this...",
        BOOK_BRIMSTONE = "the end of what?... I don't want it to end now!",

        PLAYER =
        {
            GENERIC = "Hiiii! %s!",
            ATTACKER = "%s ,I never thought you would do this...",
            MURDERER = "I'M SORRY, but I hope you understand that it wasn't intentional..",
            REVIVER = "%s, aww this was so cute, thank you!",
            GHOST = "%s I will give you my heart so you can forgive me!",
            FIRESTARTER = "what.. are you doing? %s.",
        },
        WILSON =
        {           
		    GENERIC = "	It's strange to be seeing you in person..",
            ATTACKER = "STOP! I NEVER COMPLAINED ABOUT THE.. STUFF.. YOU DO!",
            MURDERER = "Sorry... I didn't want to have to do this, but you gave me no other choice, %s!",
            REVIVER = "%s ,It will be nice to be able to talk to you in person now!",
            GHOST = "It's incredible how your hair still holds its shape.",
            FIRESTARTER = "what kind of.. scientific thing are you doing?, %s.",
        },
        WOLFGANG =
        {
            GENERIC = "Hello!! %s!",
            ATTACKER = "What? We don't need to fight, it's unfair.",
            MURDERER = "ugh.. sorry.",
            REVIVER = "%s ,thank you! this was cute",
            GHOST = "You should be more careful! you're strong, but you're not two.",
            FIRESTARTER = "You should train more safely, %s!",
        },
        WAXWELL =
        {
            GENERIC = "Oh, it's you.. hi, %s!",
            ATTACKER = "I never trusted you anyway...",
            MURDERER = "I'll show you a real magic trick.",
            REVIVER = "Hmm, maybe you really have changed, %s ",
            GHOST = "Ugh... you spent years waiting to be saved, %s! can't you wait just a little longer?",
            FIRESTARTER = "%s? What did you do this time?",
        },
        WX78 =
        {
            GENERIC = "Hello! %s!",
            ATTACKER = "Hey! %s? You're kind of insensitive sometimes, that wasn't cool.",
            MURDERER = "Sorry, %s! I promise it'll just be a tiny shock.",
            REVIVER = "Thanks, It seems like you've become more empathetic...",
            GHOST = "I hope this helps you, %s! I'll give you some gears later.",
            FIRESTARTER = "So... %s are you okay? You look stressed.",
        },
        WILLOW =
        {
            GENERIC = "Hii, %s! hmm You remind me of someone...",
            ATTACKER = "%s? HEY! STOP, I DON'T HAVE ANY CHARCOAL!",
            MURDERER = "I'm sorry, I didn't mean to..",
            REVIVER = "Thank you, %s, that really warms my heart.",
            GHOST = "Wait a bit! I'll give you a nice hot drink after that, %s.",
            FIRESTARTER = "Again? You definitely need to stop playing with fire...",
        },
        WENDY =
        {
            GENERIC = "Hey... hmm, if you want to talk, I'm always here, %s!",
            ATTACKER = "%s , I know you're in a very fragile state psychologically, but are you alright?",
            MURDERER = "Oh! sorry! It was an accident!",
            REVIVER = "%s , Thank you... that's really nice of you...",
            GHOST = "I DON'T KNOW WHICH ONE IT IS, I WILL BRING YOU A HEART, %s.",
            FIRESTARTER = "That's fine.. if it makes you feel better, %s.",
        },
        WOODIE =
        {
            GENERIC = "Nice to meet you, %s!",
            ATTACKER = "%s You've seemed a bit strange lately, is something on your mind?",
            MURDERER = "ugh.. you don't seem to care about anything in nature",
            REVIVER = "Thank you, %s, I would do the same for you.",
            GHOST = "Hehe... it's funny that you can still cut wood like that. sorry, I'll help you in a sec, %s",
            BEAVER = "Somehow, I can still recognize you like this, %s.",
            BEAVERGHOST = "I'll help you in a sec, %s",
            MOOSE = "You seem constantly angry.. did I do something?",
            MOOSEGHOST = "I'll help you in a sec, %s",
            GOOSE = "Heheh... you're so cute and silly, I'd like to hug you.",
            GOOSEGHOST = "I'll help you in a sec, %s",
            FIRESTARTER = "Don't you think cutting down the trees is more useful than burning them? %s.",
        },
        WICKERBOTTOM =
        {
            GENERIC = "Hello, %s, could you teach me a bit about farming?",
            ATTACKER = "Hmm.. %s seems really distant lately... I wonder if I did something.",
            MURDERER = "SORRY! I just wanted to borrow a book.",
            REVIVER = "Thank you, %s, you are very kind. I admire you.",
            GHOST = "I'm about to revive you! in the meantime, do you want a book to keep yourself occupied %s?",
            FIRESTARTER = "Uhh, was that burning smell actually caused by you?",
        },
        WES =
        {
            GENERIC = "Hello, %s! wait.. what did you say? Sorry, I haven't learned sign language yet...",
            ATTACKER = "Hmm.. %s seems strange. I wonder if everything is okay between us.",
            MURDERER = "Sorry! I ended up not noticing you on the way.",
            REVIVER = "Aww, %s, that's so cute, thank you.",
            GHOST = "Wait there little clown! im going to get you a heart!",
            FIRESTARTER = "WHY? well... I don't think I'll ever know the reason.",
        },
        WEBBER =
        {
            GENERIC = " Hello %s!! How is your day going?",
            ATTACKER = "I want to be suspicious of him... he's so sweet.",
            MURDERER = "WHY %s?  IS THIS SOME KIND OF JOKE BECAUSE OF MY PHOBIA? I DIDN'T LIKE IT.",
            REVIVER = "Thank you, %s, I don't feel so scared now.",
            GHOST = "are you ok %s? What happened? I'll get you a heart.",
            FIRESTARTER = "Hey! That's dangerous! please be more careful next time.",
        },
        WATHGRITHR =
        {
            GENERIC = "Hello, %s!",
            ATTACKER = "I'm afraid %s, try to kill me",
            MURDERER = "Sorry, %s, but it looks like the tables have turned.",
            REVIVER = "thank you, %s, that was really brave of you.",
            GHOST = "Why... do you have your hat on your ghost's head %s? Anyway, I'm going to get something to revive you.",
            FIRESTARTER = "Are you trying out a different performance, %s? ",
        },
        WINONA =
        {
            GENERIC = "Hii! how is your day going %s?",
            ATTACKER = "I think %s wants to smash my head with a hammer..",
            MURDERER = "Sorry, %s, but i think it's time for you to get some rest.",
            REVIVER = "Thank you, %s, you are really good at everything you do.",
            GHOST = "Looks like someone threw a wrench into your plans.",
            FIRESTARTER = "Things are burning up at the factory.",
        },
        WORTOX =
        {
            GENERIC = "Greetings to you, %s!",
            ATTACKER = "I knew %s couldn't be trusted!",
            MURDERER = "Time to grab the imp by the horns!",
            REVIVER = "Thanks for lending a helping claw, %s.",
            GHOST = "I reject the reality of ghosts and imps.",
            FIRESTARTER = "%s is becoming a survival liability.",
        },
        WORMWOOD =
        {
            GENERIC = "Greetings, %s!",
            ATTACKER = "%s seems pricklier than usual today.",
            MURDERER = "Prepare to get weed whacked, %s!",
            REVIVER = "%s never gives up on his friends.",
            GHOST = "You need some help, lil guy?",
            FIRESTARTER = "I thought you hated fire, %s.",
        },
        WARLY =
        {
            GENERIC = "Greetings, %s!",
            ATTACKER = "Well, this is a recipe for disaster.",
            MURDERER = "I hope you don't have any half-baked plans to murder me!",
            REVIVER = "Always rely on %s to cook up a plan.",
            GHOST = "Maybe he was cooking with ghost peppers.",
            FIRESTARTER = "He's gonna flambé the place right down!",
        },

        WURT =
        {
            GENERIC = "hIiiiII, %s!",
            ATTACKER = "%s why you are doing this?",
            MURDERER = "sorry.. i didn't want to do this...",
            REVIVER = "AWW THANK YOU, YOU ARE THE BEST, %s!",
            GHOST = "%s ,calm down, No need to be scared, I'll get something to revive you!",
            FIRESTARTER = "DON'T PLAY WITH FIRE, IT CAN BURN YOU!",
        },

        MIGRATION_PORTAL =
        {
            GENERIC = "I get anxious just thinking about being with so many people...",
            OPEN = "Should I go there? What should I do? What if they don't like me?",
            FULL = "NOW I DEFINITELY DON'T WANT TO GO IN THERE",
        },
        GLOMMER = 
        {
            GENERIC = "I LOVE YOU! YOU'RE MY FAVORITE!! ... I should have said that more quietly, right? Don't tell anyone... shh",
            SLEEPING = "HE'S SO CUTE SLEEPING, he definitely needs a blanket and a teddy bear!",
        },
        GLOMMERFLOWER =
        {
            GENERIC = "IT'S SO BEAUTIFUL! AND SHINY! It matches the gloomer perfectly!",
            DEAD = "sniff... I... I'M SORRY.. I DIDN'T... I DIDN'T MEAN TO... I'LL TAKE BETTER CARE OF YOU NEXT TIME...",
        },
        GLOMMERWINGS = "they... are so... beautiful... i-i'm sorry... for not taking good care of you... this time...",
        GLOMMERFUEL = "IT LOOKS LIKE GUM! But it definitely doesn't taste the same...",
        BELL = "I have good memories with this!",
        STATUEGLOMMER =
        {
            GENERIC = "It's one of the best sculptures I've ever seen! I'd definitely like to decorate something special close to this for Gloomer!",
            EMPTY = "the statue looks so sad this way...",
        },

        LAVA_POND_ROCK = "It looks like coal! But it's definitely much hotter.",

		WEBBERSKULL = "this.. is... him for real?... I don't want to look at this!",
		WORMLIGHT = "I don't know if this looks safe to eat, but it looks tasty!",
		WORMLIGHT_LESSER = "This one looks less tasty..",
		WORM =
		{
		    PLANT = "I wonder if this was planted by someone? I don't know if I should take it...",
		    DIRT = "It seems to be just dirt...",
		    WORM = "AHHHH I'VE NEVER SEEN AN EARTHWORM THIS SIZE! hmmm.. but its design is really cool..",
		},
        WORMLIGHT_PLANT = "I don't know if I should take it...",
		MOLE =
		{
			HELD = "Don't hide, I want to be your friend!",
			UNDERGROUND = "hey! get out of there! i want to say hi!",
			ABOVEGROUND = "Hi! How are you, little one?",
		},
		MOLEHILL = "Would you accept a visit from my rabbit friends? I think you would get along great!",
		MOLEHAT = "using this hurts my eyes... but it's a relief to be able to see more freely in the dark",

		EEL = "poor thing.. I'm not going to eat that!",
		EEL_COOKED = "I can't even look at this!",
		UNAGI = "I would like to know what this tastes like but without fish!!",
		EYETURRET = "I get anxious with this looking at me...",
		EYETURRET_ITEM = "At least you're not looking at me now..",
		MINOTAURHORN = "It's sad that we had to kill him...",
		MINOTAURCHEST = "please there has to be a datelepuff there...",
		THULECITE_PIECES = "Thank you goddess Charlie for this not being gold..",
		POND_ALGAE = "It's so cute! I bet a village of water gnomes lives down there!",
		GREENSTAFF = "I hope I don't accidentally deconstruct myself using this...",
		GIFT = "Aww, it's for me? no need! You didn't spend much resources on that, did you?",
        GIFTWRAP = "I didn't tear the packaging, did I?",
		POTTEDFERN = "Awww! It's so cute! And it's a great decoration! I'll take care of you.",
        SUCCULENT_POTTED = "You look even better in this little pot! I hope you like it too!",
		SUCCULENT_PLANT = "I remember seeing them a lot before coming here, they are very beautiful!",
		SUCCULENT_PICKED = "I will find a new home for you!",
		SENTRYWARD = "Unfortunately I don't see much use for it... but it has a great design!",
        TOWNPORTAL =
        {
			GENERIC = "I don't usually like desert-related things, but this is really cool",
			ACTIVE = "Please don't let me disappear from existence!",
		},
        TOWNPORTALTALISMAN = 
        {
			GENERIC = "it's a smaller version!",
			ACTIVE = "should I run now?",
		},
        WETPAPER = "ugh... can I still use this?",
        WETPOUCH = "I don't even want to look at how things are inside...",
        MOONROCK_PIECES = "It's so cool! I didn't want to have to break it.",
        MOONBASE =
        {
            GENERIC = "something seems to be missing..",
            BROKEN = "Noooo! why it's broken?",
            STAFFED = "Now what?",
            WRONGSTAFF = "I have a distinct feeling this isn't right.",
            MOONSTAFF = "The stone lit it up somehow.",
        },
        MOONDIAL = 
        {
			GENERIC = "I can see myself in there! But.. I look different.",
			NIGHT_NEW = "the moon is beginning to form.",
			NIGHT_WAX = "the moon is rising.",
			NIGHT_FULL = "the moon is huge!",
			NIGHT_WANE = "the moon is disappearing..",
			CAVE = "I can't see anything in there.",
			WEREBEAVER = "only_used_by_woodie", --woodie specific
        },
		THULECITE = "I feel so relieved that this isn't gold!",
		ARMORRUINS = "It's so bright.",
		ARMORSKELETON = "I don't feel it's right to wear this...",
		SKELETONHAT = "my head hurts a lot wearing this.",
		RUINS_BAT = "I don't think it's respectful to use his wing as a weapon!",
		RUINSHAT = "It's pretty cool!",
		NIGHTMARE_TIMEPIECE =
		{
            CALM = "I'm anxious, but everything seems fine..",
            WARN = "I don't feel like things should be changing like this.",
            WAXING = "I'M SCARED! It doesn't feel safe here!",
            STEADY = "things seem to be calming down, but I should be careful!",
            WANING = "I think things will soon calm down again...",
            DAWN = "Phew! This nightmare is almost over!",
            NOMAGIC = "there's nothing strange around here.",
		},
		BISHOP_NIGHTMARE = "he doesn't look well.. i wish i could help.",
		ROOK_NIGHTMARE = "poor thing, he looks tormented!",
		KNIGHT_NIGHTMARE = "Maybe if I give him grass he will feel better?",
		MINOTAUR = "they doesn't look well, maybe I can help?",
		SPIDER_DROPPER = "AAAAH! DON'T JUMP ON ME PLEASE!",
		NIGHTMARELIGHT = "My head hurts getting close to this.",
		NIGHTSTICK = "I hope I don't accidentally hit this in my face.",
		GREENGEM = "It's so beautiful! I've never seen one like this.",
		MULTITOOL_AXE_PICKAXE = "This seems strangely functional.",
		ORANGESTAFF = "É você mesmo? rainha telepuff.",
		YELLOWAMULET = "It's so bright! It looks like a sun.",
		GREENAMULET = "I wish I had twenty of these!",
		SLURPERPELT = "It looks like the fur of a beardlord friend!",	

		SLURPER = "It looks so soft! I want to hug it!",
		SLURPER_PELT = "It looks like the fur of a beardlord friend!",
		ARMORSLURPER = "His little face is so cute!",
		ORANGEAMULET = "It's so much fun to use this! until everything starts falling to the floor...",
		YELLOWSTAFF = "It's so cool to be able to create multiple suns!",
		YELLOWGEM = "It looks like the center of a flower!",
		ORANGEGEM = "Aww reminds me of wheelson!",
        OPALSTAFF = "It's so beautiful! I don't want to have to deconstruct it...",
        OPALPRECIOUSGEM = "It's the most beautiful gem I've ever seen!",
        TELEBASE = 
		{
			VALID = "It seems right, but I don't have a good feeling about using this.",
			GEMS = "missing some gems",
		},
		GEMSOCKET = 
		{
			VALID = "seems right. I think..",
			GEMS = "missing a purple gem",
		},
		STAFFLIGHT = "IT'S A MINI SUN!!",
        STAFFCOLDLIGHT = "IT'S AN EVEN MORE BEAUTIFUL SUN!",

        ANCIENT_ALTAR = "I want to know the lore..",

        ANCIENT_ALTAR_BROKEN = "NOOO. WHY?",

        ANCIENT_STATUE = "It's even more scary seeing this in person..",

        LICHEN = "Yummy!.",
		CUTLICHEN = "I have to eat it fast!",

		CAVE_BANANA = "BANANA??",
		CAVE_BANANA_COOKED = "i usually dont like cooked banana, but this one looks tasty!",
		CAVE_BANANA_TREE = "IT'S BEAUTIFUL!",
		ROCKY = "they are cute!",
		
		COMPASS =
		{
			GENERIC="I don't know how to use this thing...",
			N = "It looks like it's forward?..",
			S = "down?",
			E = "right...",
			W = "left? right?",
			NE = "to the side... on the right",
			SE = "down... sideways?..",
			NW = "to the side... on the left",
			SW = "down... sideways?..",
		},

        HOUNDSTOOTH = "reminds me of Nina...",
        ARMORSNURTLESHELL = "It's so cute! I'm going to be a little snail!",
        BAT = "You guys are so cute!",
        BATBAT = "I said it wouldn't be cool to use that as a weapon...",
        BATWING = "poor thing..",
        BATWING_COOKED = "disgusting..",
        BATCAVE = "please don't wake up...",
        BEDROLL_FURRY = "I do not approve of this.",
        BUNNYMAN = "Hellooo! How are you guys?",
        FLOWER_CAVE = "it's so bright... and pretty!",
        GUANO = "ugh! get that away from me!",
        LANTERN = "It's so cool to be able to craft these things!",
        LIGHTBULB = "Reminds me of my fur.",
        MANRABBIT_TAIL = "I feel violated.",
        MUSHROOMHAT = "I LOOK LIKE A GNOME FAIRY! I LOVE IT!",
        MUSHROOM_LIGHT2 =
        {
            ON = "I wish it had a pink light..",
            OFF = "things turned so sad, with this turned off",
            BURNT = "THIS IS SO EXPENSIVE! WHO BURNED IT?",
        },
        MUSHROOM_LIGHT =
        {
            ON = "I wish it had a pink light..",
            OFF = "things turned so sad, with this turned off",
            BURNT = "THIS IS SO EXPENSIVE! WHO BURNED IT?",
        },
        SLEEPBOMB = "I hope I don't drop it by accident..",
        MUSHROOMBOMB = "It's very pretty!",
        SHROOM_SKIN = "poor thing..",
        TOADSTOOL_CAP =
        {
            EMPTY = "I wonder if this hole had a giant carrot one day...",
            INGROUND = "looks yummy!",
            GENERIC = "it stinks a lot... but it's pretty!",
        },
        TOADSTOOL =
        {
            GENERIC = "Awww I'm sure they just want a hug!",
            RAGE = "PLEASE CALM DOWN!",
        },
        MUSHROOMSPROUT =
        {
            GENERIC = "so cool!",
            BURNT = "why??",
        },
        MUSHTREE_TALL =
        {
            GENERIC = "It's SO MAGIC!!",
            BLOOM = "the smell is horrible.. but it's still beautiful!",
        },
        MUSHTREE_MEDIUM =
        {
            GENERIC = "It's SO MAGIC!!",
            BLOOM = "It has such a cool form!",
        },
        MUSHTREE_SMALL =
        {
            GENERIC = "It's SO MAGIC!!",
            BLOOM = "tiny and smelly",
        },
        MUSHTREE_TALL_WEBBED = "It was so beautiful! Why did they have to ruin everything?",
        SPORE_TALL =
        {
            GENERIC = "My god, can we be like, best friends?",
            HELD = "I WILL TRY TO TAKE CARE OF YOU THE BEST I CAN.",
        },
        SPORE_MEDIUM =
        {
            GENERIC = "I hope you last forever!",
            HELD = "I WILL TRY TO TAKE CARE OF YOU THE BEST I CAN.",
        },
        SPORE_SMALL =
        {
            GENERIC = "You're the best!!",
            HELD = "I WILL TRY TO TAKE CARE OF YOU THE BEST I CAN.",
        },
        RABBITHOUSE =
        {
            GENERIC = "You can say it, it's a great invention of ours, right?",
            BURNT = "WHY? IT WAS PERFECT.",
        },
        SLURTLE = "You guys are cute, but you could be less greedy.",
        SLURTLE_SHELLPIECES = "I didn't want it to break...",
        SLURTLEHAT = "I think if a meteor fell on my head it would still protect me.",
        SLURTLEHOLE = "\"ew\".",
        SLURTLESLIME = "ew, looks like phlegm.",
        SNURTLE = "He's cute!",
        SPIDER_HIDER = "AAA! GET OUT!",
        SPIDER_SPITTER = "JUST LEAVE ME ALONE!",
        SPIDERHOLE = "I start to itch just imagining it in there!",
        SPIDERHOLE_ROCK = "I start to itch just imagining it in there!",
        STALAGMITE = "It looks like gnomes if you look closely...",
        STALAGMITE_TALL = "Tall gnome.",
        TREASURECHEST_TRAP = "WHY ??",

        TURF_CARPETFLOOR = "phew! it is not wet..",
        TURF_CHECKERFLOOR = "Ugh.. It's so asymmetrical..",
        TURF_DIRT = "I love this one!",
        TURF_FOREST = "I love this one too!",
        TURF_GRASS = "I love this one too!",
        TURF_MARSH = "I love this one too!",
        TURF_METEOR = "I have a strange feeling about this one.",
        TURF_PEBBLEBEACH = "how does this work?..",
        TURF_ROAD = "Classic! this is one of my favorites.",
        TURF_ROCKY = "A chunk of ground.",
        TURF_SAVANNA = "A chunk of ground.",
        TURF_WOODFLOOR = "These are floorboards.",

		TURF_CAVE="Yet another ground type.",
		TURF_FUNGUS="Yet another ground type.",
		TURF_SINKHOLE="Yet another ground type.",
		TURF_UNDERROCK="Yet another ground type.",
		TURF_MUD="Yet another ground type.",

		TURF_DECIDUOUS = "Yet another ground type.",
		TURF_SANDY = "Yet another ground type.",
		TURF_BADLANDS = "Yet another ground type.",
		TURF_DESERTDIRT = "A chunk of ground.",
		TURF_FUNGUS_GREEN = "A chunk of ground.",
		TURF_FUNGUS_RED = "A chunk of ground.",
		TURF_DRAGONFLY = "Do you want proof that it's fireproof?",

		POWCAKE = "Science help us.",
        CAVE_ENTRANCE = "I wonder if that rock could be moved.",
        CAVE_ENTRANCE_RUINS = "It's probably hiding something.",
       
       	CAVE_ENTRANCE_OPEN = 
        {
            GENERIC = "The earth itself rejects me!",
            OPEN = "I bet there's all sorts of things to discover down there.",
            FULL = "I'll have to wait until someone leaves to enter.",
        },
        CAVE_EXIT = 
        {
            GENERIC = "I'll just stay down here, I suppose.",
            OPEN = "I've had enough discovery for now.",
            FULL = "The surface is too crowded!",
        },

		MAXWELLPHONOGRAPH = "So that's where the music was coming from.",
		BOOMERANG = "Aerodynamical!",
		PIGGUARD = "He doesn't look as friendly as the others.",
		ABIGAIL = "Do you... remember me?",
		ADVENTURE_PORTAL = "I'm not sure I want to fall for that a second time.",
		AMULET = "I feel so safe when I get to wear it.",
		ANIMAL_TRACK = "Tracks left by food. I mean... an animal.",
		ARMORGRASS = "Hopefully there aren't any bugs in it.",
		ARMORMARBLE = "That looks really heavy.",
		ARMORWOOD = "That is a perfectly reasonable piece of clothing.",
		ARMOR_SANITY = "Wearing that makes me feel safe and insecure.",
		ASH =
		{
			GENERIC = "All that's left after the fire has done its job.",
			REMAINS_GLOMMERFLOWER = "The flower was consumed by fire in the teleportation!",
			REMAINS_EYE_BONE = "The eyebone was consumed by fire in the teleportation!",
			REMAINS_THINGIE = "There's a perfectly scientific explanation for that.",
		},
		AXE = "A trusty axe.",
		BABYBEEFALO = 
		{
			GENERIC = "Awwww. So cute!",
		    SLEEPING = "Sweet dreams, smelly.",
        },
        BUNDLE = "Our supplies are in there!",
        BUNDLEWRAP = "Wrapping things up should make them easier to carry.",
		BACKPACK = "You could fit a whole lot of science in there.",
		BACONEGGS = "The perfect breakfast for a man of science.",
		BANDAGE = "Seems sterile enough.",
		BASALT = "That's too strong to break through!",
		BEARDHAIR = "It's only gross when they're not your own.",
		BEARGER = "What a bear of a badger.",
		BEARGERVEST = "Welcome to the hibernation station!",
		ICEPACK = "The fur keeps the temperature inside stable.",
		BEARGER_FUR = "A mat of thick fur.",
		BEDROLL_STRAW = "Looks comfy, but it smells like mildew.",
		BEEQUEEN = "Keep that stinger away from me!",
		BEEQUEENHIVE = 
		{
			GENERIC = "It's too sticky to walk on.",
			GROWING = "Was that there before?",
		},
        BEEQUEENHIVEGROWN = "How in science did it get so big?!",
        BEEGUARD = "It's guarding the queen.",
        HIVEHAT = "The world seems less a little crazy when I wear it.",
        MINISIGN =
        {
            GENERIC = "I could draw better than that!",
            UNDRAWN = "We should draw something on there.",
        },
        MINISIGN_ITEM = "It's not much use like this. We should place it.",
		BEE =
		{
			GENERIC = "To bee or not to bee.",
			HELD = "Careful!",
		},
		BEEBOX =
		{
			READY = "It's full of honey.",
			FULLHONEY = "It's full of honey.",
			GENERIC = "Bees!",
			NOHONEY = "It's empty.",
			SOMEHONEY = "Need to wait a bit.",
			BURNT = "How did it get burned?!!",
		},
		MUSHROOM_FARM =
		{
			STUFFED = "That's a lot of mushrooms!",
			LOTS = "The mushrooms have really taken to the log.",
			SOME = "It should keep growing now.",
			EMPTY = "It could use a spore. Or a mushroom transplant.",
			ROTTEN = "The log is dead. We should replace it with a live one.",
			BURNT = "The power of science compelled it.",
			SNOWCOVERED = "I don't think it can grow in this cold.",
		},
		BEEFALO =
		{
			FOLLOWER = "He's coming along peacefully.",
			GENERIC = "It's a beefalo!",
			NAKED = "Aww, he's so sad.",
			SLEEPING = "These guys are really heavy sleepers.",
            --Domesticated states:
            DOMESTICATED = "This one is slightly less smelly than the others.",
            ORNERY = "It looks deeply angry.",
            RIDER = "This fellow appears quite ridable.",
            PUDGY = "Hmmm, there may be too much food inside it.",
		},

		BEEFALOHAT = "That's a case of hat-hair waiting to happen.",
		BEEFALOWOOL = "It smells like beefalo tears.",
		BEEHAT = "Protects your skin, but squashes your meticulous coiffure.",
        BEESWAX = "Beeswax is a scientifically proven preservative!",
		BEEHIVE = "It's buzzing with activity.",
		BEEMINE = "It buzzes when shaken.",
		BEEMINE_MAXWELL = "Bottled mosquito rage!",
		BERRIES = "Red berries taste the best.",
		BERRIES_COOKED = "I don't think heat improved them.",
        BERRIES_JUICY = "Extra tasty, though they won't last long.",
        BERRIES_JUICY_COOKED = "Better eat them before they spoil!",
		BERRYBUSH =
		{
			BARREN = "I think it needs to be fertilized.",
			WITHERED = "Nothing will grow in this heat.",
			GENERIC = "I think those are the edible kind.",
			PICKED = "Maybe they'll grow back?",
			DISEASED = "It looks pretty sick.",
			DISEASING = "Err, something's not right.",
			BURNING = "It's very much on fire.",
		},
		BERRYBUSH_JUICY =
		{
			BARREN = "It won't make any berries in this state.",
			WITHERED = "The heat even dehydrated the juicy berries!",
			GENERIC = "I should leave them there until it's time to eat.",
			PICKED = "The bush is working hard on the next batch.",
			DISEASED = "It looks pretty sick.",
			DISEASING = "Err, something's not right.",
			BURNING = "It's very much on fire.",
		},
		BIGFOOT = "That is one biiig foot.",
		BIRDCAGE =
		{
			GENERIC = "Now it just needs a bird.",
			OCCUPIED = "Who's a good bird?",
			SLEEPING = "Awwww, he's asleep.",
			HUNGRY = "He's looking a bit peckish.",
			STARVING = "Has no one fed you in awhile?",
			DEAD = "Maybe he's just resting?",
			SKELETON = "That bird is definitely deceased.",
		},
		BIRDTRAP = "Gives me a net advantage!",
		CAVE_BANANA_BURNT = "Not my fault!",
		BIRD_EGG = "A small, normal egg.",
		BIRD_EGG_COOKED = "Sunny side yum!",
		BISHOP = "Back off, preacherman!",
		BLOWDART_FIRE = "This seems fundamentally unsafe.",
		BLOWDART_SLEEP = "Just don't breathe in.",
		BLOWDART_PIPE = "Good practice for my birthday cake!",
		BLOWDART_YELLOW = "It has shocking accuracy.",
		BLUEAMULET = "Cool as ice!",
		BLUEGEM = "It sparkles with cold energy.",
		BLUEPRINT = 
		{ 
            COMMON = "It's scientific!",
            RARE = "It's REALLY scientific!",
        },
        SKETCH = "A picture of a sculpture. We'll need somewhere to make it.",
		BLUE_CAP = "It's weird and gooey.",
		BLUE_CAP_COOKED = "It's different now...",
		BLUE_MUSHROOM =
		{
			GENERIC = "It's a mushroom.",
			INGROUND = "It's sleeping.",
			PICKED = "I wonder if it will come back?",
		},
		BOARDS = "Boards.",
		BONESHARD = "Bits of bone.",
		BONESTEW = "A stew to put some meat on your bones.",
		BUGNET = "For catching bugs.",
		BUSHHAT = "It's kind of scratchy.",
		BUTTER = "I can't believe it's butter!",
		BUTTERFLY =
		{
			GENERIC = "Butterfly, flutter by.",
			HELD = "Now I have you!",
		},
		BUTTERFLYMUFFIN = "We threw the recipe away and just kind of winged it.",
		BUTTERFLYWINGS = "Without these, it's just a butter.",
		BUZZARD = "What a bizarre buzzard!",

		SHADOWDIGGER = "Oh good. Now there's more of him.",

		CACTUS = 
		{
			GENERIC = "Sharp but delicious.",
			PICKED = "Deflated, but still spiny.",
		},
		CACTUS_MEAT_COOKED = "Grilled fruit of the desert.",
		CACTUS_MEAT = "There are still some spines between me and a tasty meal.",
		CACTUS_FLOWER = "A pretty flower from a prickly plant.",

		COLDFIRE =
		{
			EMBERS = "That fire needs more fuel or it's going to go out.",
			GENERIC = "Sure beats darkness.",
			HIGH = "That fire is getting out of hand!",
			LOW = "The fire's getting a bit low.",
			NORMAL = "Nice and comfy.",
			OUT = "Well, that's over.",
		},
		CAMPFIRE =
		{
			EMBERS = "That fire needs more fuel or it's going to go out.",
			GENERIC = "Sure beats darkness.",
			HIGH = "That fire is getting out of hand!",
			LOW = "The fire's getting a bit low.",
			NORMAL = "Nice and comfy.",
			OUT = "Well, that's over.",
		},
		CANE = "Technically walking is just controlled falling.",
		CATCOON = "A playful little thing.",
		CATCOONDEN = 
		{
			GENERIC = "It's a den in a stump.",
			EMPTY = "Its owner ran out of lives.",
		},
		CATCOONHAT = "Ears hat!",
		COONTAIL = "I think it's still swishing.",
		CARROT = "Yummy! They're so tasty!",
		CARROT_COOKED = "They taste even better this way!",
		CARROT_PLANTED = "I can smell your sweet scent from far away!",
		CARROT_SEEDS = "Even the seeds are tasty!",
		CARROT_OVERSIZED = "GIMME ALL!",
		CORN_OVERSIZED = "YAY! GIANT CORN!",
        PUMPKIN_OVERSIZED = "YYIIPE! Now i can make a huge, scary pumpkin for Halloween!",
        EGGPLANT_OVERSIZED = "i'm sure that you guys would make a good bean bag!",
        DURIAN_OVERSIZED = "YAYY!.. i hope someone.. likes it.",
        POMEGRANATE_OVERSIZED = "looks like a big flower! i love it!",
        DRAGONFRUIT_OVERSIZED = "looks like a dragon's skin! so cool!",
        WATERMELON_OVERSIZED = "It's so cute'",
        TOMATO_OVERSIZED = "Delicious!",
        POTATO_OVERSIZED = "YYIPEE! it is almost as good as carrots!",
        ASPARAGUS_OVERSIZED = "It looks like a succulent! I bet it's delicious.",
        ONION_OVERSIZED = "I'm sure this will yield some very good recipes!",
        GARLIC_OVERSIZED = "It doesn't smell that good.. but it will definitely taste good in something!",
        PEPPER_OVERSIZED = "Ouch, my eyes burn just looking at it, it's so spicy!",

		VEGGIE_OVERSIZED_ROTTEN = "sorry for not taking good care of you guys..",
		
		FARM_PLANT =
		{
			GENERIC = "Beautiful plant!",
			SEED = "can you grow a little faster?",
			GROWING = "I just need to wait a little longer...",
			FULL = "YAY! tasty!",
			ROTTEN = "oh no! i forget about you guys.. sorry..",
			FULL_OVERSIZED = "Big and tasty!",
			ROTTEN_OVERSIZED = "sorry for not taking good care of you guys..",
			FULL_WEED = "This is no place for you guys!",

			BURNING = "WHERE'S MY WATERING CAN?",
		},
		
		FRUITFLY = "UGH! PLEASE! GO AWAY!",
        LORDFRUITFLY = "SHOO! SHOO! I NEED THESE PLANTS, SORRY!",
        FRIENDLYFRUITFLY = "AWW! you're so cute! i adore you",
        FRUITFLYFRUIT = "Oh! you like this thing? adorable!",
		
		SEEDPOUCH = "I feel like a real gardener!",
		
		TROPHYSCALE_OVERSIZEDVEGGIES =
		{
			GENERIC = "I hope my veggies are big enough for this!",
			HAS_ITEM = "Weight: {weight}\nHarvested on day: {day}\nIt looks really good!",
			HAS_ITEM_HEAVY = "Weight: {weight}\nHarvested on day: {day}\nWow! It is gigantic! and pretty!",
            HAS_ITEM_LIGHT = "What i did wrong?",
			BURNING = "NOO! I WORK SO HARD IN THIS!",
			BURNT = "Why...",
        },
		
		FARM_PLOW = "Wow, they are really putting a lot of effort into this!",
		FARM_PLOW_ITEM = "Woah! how this thing works? looks like magic!",
		FARM_HOE = "they're ready to be doing some yummy snacks!",
		GOLDEN_FARM_HOE = "i don't like it a lot... but it is useful!",
		NUTRIENTSGOGGLESHAT = "Woah! So much to learn!",
		PLANTREGISTRYHAT = "This thing is really useful!",

        FARM_SOIL_DEBRIS = "this is not a place for you...",

		FIRENETTLES = "Looks bad..",
		FORGETMELOTS = "You are such a beautiful flower, but blossoms aren't always a good thing in here..",
		SWEETTEA = "at least you're good in this, maybe i was wrong..",
		TILLWEED = "i'm certain that you are going to be good on something! but not on my farm..",
		TILLWEEDSALVE = "yeah.. i think this works..",
        WEED_IVY = "so cute! and thorny!",
        IVY_SNARE = "What? I thought we were friends...",
		
		COMPOSTINGBIN =
        {
            GENERIC = "Really useful!",
            WET = "it looks a little gross..",
            DRY = "it is to solid.",
            BALANCED = "I think it's perfect like this.",
            BURNT = "what? what happened?",
        },
        COMPOST = "good for delicious veggies!",
        SOIL_AMENDER =
		{
			GENERIC = "i think plants would like it",
			STALE = "don't smell good..",
			SPOILED = "i think plants would like it?",
		},

		SOIL_AMENDER_FERMENTED = "It's perfect!",

        WATERINGCAN =
        {
            GENERIC = "so cute! always wanted one of these",
            EMPTY = "Oh, yes, I need to put water in it.",
        },
        PREMIUMWATERINGCAN =
        {
            GENERIC = "It's still cute, but it looks a little off with that beak..",
            EMPTY = "Oh, yes, I need to put water in it.",
        },
		
		RABBITKING_AGGRESSIVE = "Calm down! I'm one of you.",
        RABBITKING_PASSIVE = "hello king, how are you going?",
        RABBITKING_LUCKY = "You look a lot like me!",
        RABBITKINGMINION_BUNNYMAN = "Hey? What? How did you guys get like this?",
        ARMOR_CARROTLURE = "It's silly, but I liked it!",
        RABBITKINGHORN = "Oh my God, are you really giving me this? Thank you!",
        RABBITKINGHORN_CHEST = "Woah! It's like magic!",
        RABBITKINGSPEAR = "I'm sad that we have to kill him...",
        RABBITHAT = "Oh my God, I'm not prepared to be a mother!",
        WORM_BOSS = "Hey! Let's talk!",
	
		CARTOGRAPHYDESK =
		{
			GENERIC = "Now I can show everyone what I found!",
			BURNING = "So much for that.",
			BURNT = "Nothing but ash now.",
		},
		WATERMELON_SEEDS = "It's a melon seed.",
		CAVE_FERN = "It's a fern.",
		CHARCOAL = "It's small, dark, and smells like burnt wood.",
        CHESSPIECE_PAWN = "I can relate.",
        CHESSPIECE_ROOK =
        {
            GENERIC = "It's even heavier than it looks.",
            STRUGGLE = "The chess pieces are moving themselves!",
        },
        CHESSPIECE_KNIGHT =
        {
            GENERIC = "It's a horse, of course.",
            STRUGGLE = "The chess pieces are moving themselves!",
        },
        CHESSPIECE_BISHOP =
        {
            GENERIC = "It's a stone bishop.",
            STRUGGLE = "The chess pieces are moving themselves!",
        },
        CHESSPIECE_MUSE = "Hmm... Looks familiar.",
        CHESSPIECE_FORMAL = "Doesn't seem very \"kingly\" to me.",
        CHESSPIECE_HORNUCOPIA = "Makes my stomach rumble just looking at it.",
        CHESSPIECE_PIPE = "That was never really my thing.",
        CHESSPIECE_DEERCLOPS = "It feels like its eye follows you.",
        CHESSPIECE_BEARGER = "It was a lot bigger up close.",
        CHESSPIECE_MOOSEGOOSE =
        {
            "Eurgh. It's so lifelike.",
        },
        CHESSPIECE_DRAGONFLY = "Ah, that brings back memories. Bad ones.",
        CHESSPIECE_BUTTERFLY = "It looks nice, doesn't it?",
        CHESSPIECE_ANCHOR = "It's as heavy as it looks.",
        CHESSPIECE_MOON = "I've been feeling pretty inspired lately.",
        CHESSJUNK1 = "A pile of broken chess pieces.",
        CHESSJUNK2 = "Another pile of broken chess pieces.",
        CHESSJUNK3 = "Even more broken chess pieces.",
		CHESTER = "Otto von Chesterfield, Esq.",
		CHESTER_EYEBONE =
		{
			GENERIC = "It's looking at me.",
			WAITING = "It went to sleep.",
		},
		COOKEDMANDRAKE = "Poor little guy.",
		COOKEDMEAT = "Charbroiled to perfection.",
		COOKEDMONSTERMEAT = "That's only somewhat more appetizing than when it was raw.",
		COOKEDSMALLMEAT = "Now there's no reason to worry about getting worms!",
		COOKPOT =
		{
			COOKING_LONG = "This is going to take a while.",
			COOKING_SHORT = "It's almost done!",
			DONE = "Mmmmm! It's ready to eat!",
			EMPTY = "It makes me hungry just to look at it.",
			BURNT = "The pot got cooked.",
		},
		CORN = "High in fructose!",
		CORN_COOKED = "Cooked and high in fructose!",
		CORN_SEEDS = "It's a corn seed.",
        CANARY =
		{
			GENERIC = "Some sort of yellow creature made of science.",
			HELD = "I'm not squishing you, am I?",
		},
        CANARY_POISONED = "It's probably fine.",

		CRITTERLAB = "Is there something in there?",
        CRITTER_GLOMLING = "What an aerodynamical creature!",
        CRITTER_DRAGONLING = "It's wyrmed its way into my heart.",
		CRITTER_LAMB = "Much less mucusy than its momma.",
        CRITTER_PUPPY = "Pretty cute for a lil monster!",
        CRITTER_KITTEN = "You'd make a good lab assistant.",
        CRITTER_PERDLING = "My feathered friend.",
		CRITTER_LUNARMOTHLING = "I keep her around because she's good at mothematics.",

		CROW =
		{
			GENERIC = "Creepy!",
			HELD = "He's not very happy in there.",
		},
		CUTGRASS = "Cut grass, ready for arts and crafts.",
		CUTREEDS = "Cut reeds, ready for crafting and hobbying.",
		CUTSTONE = "Seductively smooth.",
		DEADLYFEAST = "A most potent dish.",
		DEER =
		{
			GENERIC = "Is it staring at me? ...No, I guess not.",
			ANTLER = "What an impressive antler!",
		},
        DEER_ANTLER = "Was that supposed to come off?",
        DEER_GEMMED = "It's being controlled by that beast!",
		DEERCLOPS = "It's enormous!!",
		DEERCLOPS_EYEBALL = "This is really gross.",
		EYEBRELLAHAT =	"It watches over the wearer.",
		DEPLETED_GRASS =
		{
			GENERIC = "It's probably a tuft of grass.",
		},
        GOGGLESHAT = "What a stylish pair of goggles.",
        DESERTHAT = "Quality eye protection.",
		DEVTOOL = "It smells of bacon!",
		DEVTOOL_NODEV = "I'm not strong enough to wield it.",
		DIRTPILE = "It's a pile of dirt... or IS it?",
		DIVININGROD =
		{
			COLD = "The signal is very faint.",
			GENERIC = "It's some kind of homing device.",
			HOT = "This thing's going crazy!",
			WARM = "I'm headed in the right direction.",
			WARMER = "Must be getting pretty close.",
		},
		DIVININGRODBASE =
		{
			GENERIC = "I wonder what it does.",
			READY = "It looks like it needs a large key.",
			UNLOCKED = "Now the machine can work!",
		},
		DIVININGRODSTART = "That rod looks useful!",
		DRAGONFLY = "That's one fly dragon!",
		ARMORDRAGONFLY = "Hot mail!",
		DRAGON_SCALES = "They're still warm.",
		DRAGONFLYCHEST = "Next best thing to a lockbox!",
		DRAGONFLYFURNACE = 
		{
			HAMMERED = "I don't think it's supposed to look like that.",
			GENERIC = "Produces a lot of heat, but not much light.", --no gems
			NORMAL = "Is it winking at me?", --one gem
			HIGH = "It's scalding!", --two gems
		},
        
        HUTCH = "Hutch Danglefish, P.I.",
        HUTCH_FISHBOWL =
        {
            GENERIC = "I always wanted one of these.",
            WAITING = "Maybe he needs some science?",
        },
		LAVASPIT = 
		{
			HOT = "Hot spit!",
			COOL = "I like to call it \"Basaliva\".",
		},
		LAVA_POND = "Magmificent!",
		LAVAE = "Too hot to handle.",
		LAVAE_COCOON = "Cooled off and chilled out.",
		LAVAE_PET = 
		{
			STARVING = "Poor thing must be starving.",
			HUNGRY = "I hear a tiny stomach grumbling.",
			CONTENT = "It seems happy.",
			GENERIC = "Aww. Who's a good monster?",
		},
		LAVAE_EGG = 
		{
			GENERIC = "There's a faint warmth coming from inside.",
		},
		LAVAE_EGG_CRACKED =
		{
			COLD = "I don't think that egg is warm enough.",
			COMFY = "I never thought I would see a happy egg.",
		},
		LAVAE_TOOTH = "It's an egg tooth!",

		DRAGONFRUIT = "What a weird fruit.",
		DRAGONFRUIT_COOKED = "The fruit's still weird.",
		DRAGONFRUIT_SEEDS = "It's a weird fruit seed.",
		DRAGONPIE = "The dragonfruit is very filling.",
		DRUMSTICK = "Ready for gobbling.",
		DRUMSTICK_COOKED = "Even better for gobbling!",
		DUG_BERRYBUSH = "Now it can be taken anywhere.",
		DUG_BERRYBUSH_JUICY = "This could be replanted closer to home.",
		DUG_GRASS = "It can be planted anywhere now.",
		DUG_MARSH_BUSH = "This needs to be planted.",
		DUG_SAPLING = "This needs to be planted.",
		DURIAN = "Oh, it smells!",
		DURIAN_COOKED = "Now it smells even worse!",
		DURIAN_SEEDS = "It's a durian seed.",
		EARMUFFSHAT = "Makes you warm and fuzzy inside. Outside, too.",
		EGGPLANT = "It doesn't look like an egg.",
		EGGPLANT_COOKED = "It's even less eggy.",
		EGGPLANT_SEEDS = "It's an eggplant seed.",
		
		ENDTABLE = 
		{
			BURNT = "A burnt vase on a burnt table.",
			GENERIC = "A flower in a vase on a table.",
			EMPTY = "I should put something in there.",
			WILTED = "Not looking too fresh.",
			FRESHLIGHT = "It's nice to have a little light.",
			OLDLIGHT = "Did we remember to pick up new bulbs?", -- will be wilted soon, light radius will be very small at this point
		},
		DECIDUOUSTREE = 
		{
			BURNING = "What a waste of wood.",
			BURNT = "I feel like I could have prevented that.",
			CHOPPED = "Take that, nature!",
			POISON = "It looks unhappy about me stealing those birchnuts!",
			GENERIC = "It's all leafy. Most of the time.",
		},
		ACORN = "There's definitely something inside there.",
        ACORN_SAPLING = "It'll be a tree soon!",
		ACORN_COOKED = "Roasted to perfection.",
		BIRCHNUTDRAKE = "A mad little nut.",
		EVERGREEN =
		{
			BURNING = "What a waste of wood.",
			BURNT = "I feel like I could have prevented that.",
			CHOPPED = "Take that, nature!",
			GENERIC = "It's all piney.",
		},
		EVERGREEN_SPARSE =
		{
			BURNING = "What a waste of wood.",
			BURNT = "I feel like I could have prevented that.",
			CHOPPED = "Take that, nature!",
			GENERIC = "This sad tree has no cones.",
		},
		TWIGGYTREE = 
		{
			BURNING = "What a waste of wood.",
			BURNT = "I feel like I could have prevented that.",
			CHOPPED = "Take that, nature!",
			GENERIC = "It's all stick-y.",			
			DISEASED = "It looks sick. More so than usual.",
		},
		TWIGGY_NUT_SAPLING = "It doesn't need any help to grow.",
        TWIGGY_OLD = "That tree looks pretty wimpy.",
		TWIGGY_NUT = "There's a stick-y tree inside it that wants to get out.",
		EYEPLANT = "I think I'm being watched.",
		INSPECTSELF = "Am I still in one piece?",
		FARMPLOT =
		{
			GENERIC = "I should try planting some crops.",
			GROWING = "Go plants go!",
			NEEDSFERTILIZER = "I think it needs to be fertilized.",
			BURNT = "I don't think anything will grow in a pile of ash.",
		},
		FEATHERHAT = "BECOME THE BIRD!",
		FEATHER_CROW = "A feather from a black bird.",
		FEATHER_ROBIN = "A redbird feather.",
		FEATHER_ROBIN_WINTER = "A snowbird feather.",
		FEATHER_CANARY = "A canary feather.",
		FEATHERPENCIL = "The feather increases the scientific properties of the writing.",
		FEM_PUPPET = "She's trapped!",
		FIREFLIES =
		{
			GENERIC = "If only I could catch them!",
			HELD = "They make my pocket glow!",
		},
		FIREHOUND = "That one is glowy.",
		FIREPIT =
		{
			EMBERS = "I should put something on the fire before it goes out.",
			GENERIC = "Sure beats darkness.",
			HIGH = "Good thing it's contained!",
			LOW = "The fire's getting a bit low.",
			NORMAL = "Nice and comfy.",
			OUT = "At least I can start it up again.",
		},
		COLDFIREPIT =
		{
			EMBERS = "I should put something on the fire before it goes out.",
			GENERIC = "Sure beats darkness.",
			HIGH = "Good thing it's contained!",
			LOW = "The fire's getting a bit low.",
			NORMAL = "Nice and comfy.",
			OUT = "At least I can start it up again.",
		},
		FIRESTAFF = "I don't want to set the world on fire.",
		FIRESUPPRESSOR = 
		{	
			ON = "Fling on!",
			OFF = "All quiet on the flinging front.",
			LOWFUEL = "The fuel tank is getting a bit low.",
		},

		FISH = "Now I shall eat for a day.",
		FISHINGROD = "Hook, line and stick!",
		FISHSTICKS = "Sticks to your ribs.",
		FISHTACOS = "Crunchy and delicious!",
		FISH_COOKED = "Grilled to perfection.",
		FLINT = "It's a very sharp rock.",
		FLOWER = 
		{
            GENERIC = "It's pretty, but it smells like a common laborer.",
            ROSE = "To match my rosy cheeks.",
        },
        FLOWER_WITHERED = "I don't think it got enough sun.",
		FLOWERHAT = "It smells like prettiness.",
		FLOWER_EVIL = "Augh! It's so evil!",
		FOLIAGE = "Some leafy greens.",
		FOOTBALLHAT = "I don't like sports.",
        FOSSIL_PIECE = "Science bones! We should put them back together.",
        FOSSIL_STALKER =
        {
			GENERIC = "Still missing some pieces.",
			FUNNY = "My scientific instincts say this isn't quite right.",
			COMPLETE = "It's alive! Oh wait, no, it's not.",
        },
        STALKER = "The skeleton fused with the shadows!",
        STALKER_ATRIUM = "Why'd it have to be so big?",
        STALKER_MINION = "Anklebiters!",
        THURIBLE = "It smells like chemicals.",
        ATRIUM_OVERGROWTH = "I don't recognize any of these symbols.",
		FROG =
		{
			DEAD = "He's croaked.",
			GENERIC = "He's so cute!",
			SLEEPING = "Aww, look at him sleep!",
		},
		FROGGLEBUNWICH = "A very leggy sandwich.",
		FROGLEGS = "I've heard it's a delicacy.",
		FROGLEGS_COOKED = "Tastes like chicken.",
		FRUITMEDLEY = "Fruity.",
		FURTUFT = "Black and white fur.", 
		GEARS = "A pile of mechanical parts.",
		GHOST = "This offends me as a scientist.",
		GOLDENAXE = "That's one fancy axe.",
		GOLDENPICKAXE = "Hey, isn't gold really soft?",
		GOLDENPITCHFORK = "Why did I even make a pitchfork this fancy?",
		GOLDENSHOVEL = "I can't wait to dig holes.",
		GOLDNUGGET = "I can't eat it, but it sure is shiny.",
		GRASS =
		{
			BARREN = "It needs poop.",
			WITHERED = "It's not going to grow back while it's so hot.",
			BURNING = "That's burning fast!",
			GENERIC = "It's a tuft of grass.",
			PICKED = "It was cut down in the prime of its life.",
			DISEASED = "It looks pretty sick.",
			DISEASING = "Err, something's not right.",
		},
		GRASSGEKKO = 
		{
			GENERIC = "It's an extra leafy lizard.",	
			DISEASED = "It looks really sick.",
		},
		GREEN_CAP = "It seems pretty normal.",
		GREEN_CAP_COOKED = "It's different now...",
		GREEN_MUSHROOM =
		{
			GENERIC = "It's a mushroom.",
			INGROUND = "It's sleeping.",
			PICKED = "I wonder if it will come back?",
		},
		GUNPOWDER = "It looks like pepper.",
		HAMBAT = "This seems unsanitary.",
		HAMMER = "Stop! It's time! To hammer things!",
		HEALINGSALVE = "The stinging means that it's working.",
		HEATROCK =
		{
			FROZEN = "It's colder than ice.",
			COLD = "That's a cold stone.",
			GENERIC = "I could manipulate its temperature.",
			WARM = "It's quite warm and cuddly... for a rock!",
			HOT = "Nice and toasty hot!",
		},
		HOME = "Someone must live here.",
		HOMESIGN =
		{
			GENERIC = "It says \"You are here\".",
            UNWRITTEN = "The sign is currently blank.",
			BURNT = "\"Don't play with matches.\"",
		},
		ARROWSIGN_POST =
		{
			GENERIC = "It says \"Thataway\".",
            UNWRITTEN = "The sign is currently blank.",
			BURNT = "\"Don't play with matches.\"",
		},
		ARROWSIGN_PANEL =
		{
			GENERIC = "It says \"Thataway\".",
            UNWRITTEN = "The sign is currently blank.",
			BURNT = "\"Don't play with matches.\"",
		},
		HONEY = "Looks delicious!",
		HONEYCOMB = "Bees used to live in this.",
		HONEYHAM = "Sweet and savory.",
		HONEYNUGGETS = "Tastes like chicken, but I don't think it is.",
		HORN = "It sounds like a beefalo field in there.",
		HOUND = "You ain't nothing, hound dog!",
		HOUNDCORPSE =
		{
			GENERIC = "The smell is not the most pleasant.",
			BURNING = "I think we're safe now.",
			REVIVING = "Science save us!",
		},
		HOUNDBONE = "Creepy.",
		HOUNDMOUND = "I've got no bones to pick with the owner. Really.",
		ICEBOX = "I have harnessed the power of cold!",
		ICEHAT = "Stay cool, boy.",
		ICEHOUND = "Are there hounds for every season?",
		INSANITYROCK =
		{
			ACTIVE = "TAKE THAT, SANE SELF!",
			INACTIVE = "It's more of a pyramid than an obelisk.",
		},
		JAMMYPRESERVES = "Probably should have made a jar.",

		KABOBS = "Lunch on a stick.",
		KILLERBEE =
		{
			GENERIC = "Oh no! It's a killer bee!",
			HELD = "This seems dangerous.",
		},
		KNIGHT = "Check it out!",
		KOALEFANT_SUMMER = "Adorably delicious.",
		KOALEFANT_WINTER = "It looks warm and full of meat.",
		KRAMPUS = "He's going after my stuff!",
		KRAMPUS_SACK = "Ew. It has Krampus slime all over it.",
		LEIF = "He's huge!",
		LEIF_SPARSE = "He's huge!",
		LIGHTER  = "It's her lucky lighter.",
		LIGHTNING_ROD =
		{
			CHARGED = "The power is mine!",
			GENERIC = "To harness the heavens!",
		},
		LIGHTNINGGOAT = 
		{
			GENERIC = "\"Baaaah\" yourself!",
			CHARGED = "I don't think it liked being struck by lightning.",
		},
		LIGHTNINGGOATHORN = "It's like a miniature lightning rod.",
		GOATMILK = "It's buzzing with tastiness!",
		LITTLE_WALRUS = "He won't be cute and cuddly forever.",
		LIVINGLOG = "It looks worried.",
		LOG =
		{
			BURNING = "That's some hot wood!",
			GENERIC = "It's big, it's heavy, and it's wood.",
		},
		LUCY = "That's a prettier axe than I'm used to.",
		LUREPLANT = "It's so alluring.",
		LUREPLANTBULB = "Now I can start my very own meat farm.",
		MALE_PUPPET = "He's trapped!",

		MANDRAKE_ACTIVE = "Cut it out!",
		MANDRAKE_PLANTED = "I've heard strange things about those plants.",
		MANDRAKE = "Mandrake roots have strange properties.",

        MANDRAKESOUP = "Well, he won't be waking up again.",
        MANDRAKE_COOKED = "It doesn't seem so strange anymore.",
        MAPSCROLL = "A blank map. Doesn't seem very useful.",
        MARBLE = "Fancy!",
        MARBLEBEAN = "I traded the old family cow for it.",
        MARBLEBEAN_SAPLING = "It looks carved.",
        MARBLESHRUB = "Makes sense to me.",
        MARBLEPILLAR = "I think I could use that.",
        MARBLETREE = "I don't think an axe will cut it.",
        MARSH_BUSH =
        {
			BURNT = "One less thorn patch to worry about.",
            BURNING = "That's burning fast!",
            GENERIC = "It looks thorny.",
            PICKED = "Ouch.",
        },
        BURNT_MARSH_BUSH = "It's all burnt up.",
        MARSH_PLANT = "It's a plant.",
        MARSH_TREE =
        {
            BURNING = "Spikes and fire!",
            BURNT = "Now it's burnt and spiky.",
            CHOPPED = "Not so spiky now!",
            GENERIC = "Those spikes look sharp!",
        },
        MAXWELL = "I hate that guy.",
        MAXWELLHEAD = "I can see into his pores.",
        MAXWELLLIGHT = "I wonder how they work.",
        MAXWELLLOCK = "Looks almost like a key hole.",
        MAXWELLTHRONE = "That doesn't look very comfortable.",
        MEAT = "It's a bit gamey, but it'll do.",
        MEATBALLS = "It's just a big wad of meat.",
        MEATRACK =
        {
            DONE = "Jerky time!",
            DRYING = "Meat takes a while to dry.",
            DRYINGINRAIN = "Meat takes even longer to dry in rain.",
            GENERIC = "I should dry some meats.",
            BURNT = "The rack got dried.",
            DONE_NOTMEAT = "In laboratory terms, we would call that \"dry\".",
            DRYING_NOTMEAT = "Drying things is not an exact science.",
            DRYINGINRAIN_NOTMEAT = "Rain, rain, go away. Be wet again another day.",
        },
        MEAT_DRIED = "Just jerky enough.",
        MERM = "Smells fishy!",
        MERMHEAD =
        {
            GENERIC = "The stinkiest thing I'll smell all day.",
            BURNT = "Burnt merm flesh somehow smells even worse.",
        },
        MERMHOUSE =
        {
            GENERIC = "Who would live here?",
            BURNT = "Nothing to live in, now.",
        },
        MINERHAT = "A hands-free way to brighten your day.",
        MONKEY = "Curious little guy.",
        MONKEYBARREL = "Did that just move?",
        MONSTERLASAGNA = "It's an affront to science.",
        FLOWERSALAD = "A bowl of foliage.",
        ICECREAM = "I scream for ice cream!",
        WATERMELONICLE = "Cryogenic watermelon.",
        TRAILMIX = "A healthy, natural snack.",
        HOTCHILI = "Five alarm!",
        GUACAMOLE = "Avogadro's favorite dish.",
        MONSTERMEAT = "Ugh. I don't think I should eat that.",
        MONSTERMEAT_DRIED = "Strange-smelling jerky.",
        MOOSE = "I don't exactly know what that thing is.",
        MOOSE_NESTING_GROUND = "It puts its babies there.",
        MOOSEEGG = "The babies are like excited electrons trying to escape.",
        MOSSLING = "Aaah! You are definitely not an electron!",
        FEATHERFAN = "Down, to bring the temperature down.",
        MINIFAN = "Somehow the breeze comes out the back twice as fast.",
        GOOSE_FEATHER = "Fluffy!",
        STAFF_TORNADO = "Spinning doom.",
        MOSQUITO =
        {
            GENERIC = "Disgusting little bloodsucker.",
            HELD = "Hey, is that my blood?",
        },
        MOSQUITOSACK = "It's probably someone else's blood...",
        MOUND =
        {
            DUG = "He probably deserved it.",
            GENERIC = "I bet there's all sorts of good stuff down there!",
        },
        NIGHTLIGHT = "It gives off a spooky light.",
        NIGHTMAREFUEL = "This stuff is crazy!",
        NIGHTSWORD = "Why would anyone make this? It's terrifying.",
        NITRE = "I'm not a geologist.",
        ONEMANBAND = "We should add a beefalo bell.",
        OASISLAKE =
		{
			GENERIC = "Is that a mirage?",
			EMPTY = "It's dry as a bone.",
		},
        PANDORASCHEST = "It may contain something fantastic! Or horrible.",
        PANFLUTE = "To serenade the animals.",
        PAPYRUS = "Some sheets of paper.",
        WAXPAPER = "Some sheets of wax paper.",
        PENGUIN = "Must be breeding season.",
        PERD = "Stupid bird! Stay away from those berries!",
        PEROGIES = "These turned out pretty good.",
        PETALS = "Sure showed those flowers who's boss!",
        PETALS_EVIL = "I'm not sure I want to hold those.",
        PHLEGM = "It's thick and pliable. And salty.",
        PICKAXE = "Iconic, isn't it?",
        PIGGYBACK = "This little piggy's gone... \"home\".",
        PIGHEAD =
        {
            GENERIC = "Looks like an offering to the beast.",
            BURNT = "Crispy.",
        },
        PIGHOUSE =
        {
            FULL = "I can see a snout pressed up against the window.",
            GENERIC = "These pigs have pretty fancy houses.",
            LIGHTSOUT = "Come ON! I know you're home!",
            BURNT = "Not so fancy now, pig!",
        },
        PIGKING = "Ewwww, he smells!",
        PIGMAN =
        {
            DEAD = "Someone should tell its family.",
            FOLLOWER = "You're part of my entourage.",
            GENERIC = "They kind of creep me out.",
            GUARD = "Looks serious.",
            WEREPIG = "Not a friendly pig!!",
        },
        PIGSKIN = "It still has the tail on it.",
        PIGTENT = "Smells like bacon.",
        PIGTORCH = "Sure looks cozy.",
        PINECONE = "I can hear a tiny tree inside it, trying to get out.",
        PINECONE_SAPLING = "It'll be a tree soon!",
        LUMPY_SAPLING = "How did this tree even reproduce?",
        PITCHFORK = "Now I just need an angry mob to join.",
        PLANTMEAT = "That doesn't look very appealing.",
        PLANTMEAT_COOKED = "At least it's warm now.",
        PLANT_NORMAL =
        {
            GENERIC = "Leafy!",
            GROWING = "Guh! It's growing so slowly!",
            READY = "Mmmm. Ready to harvest.",
            WITHERED = "The heat killed it.",
        },
        POMEGRANATE = "It looks like the inside of an alien's brain.",
        POMEGRANATE_COOKED = "Haute Cuisine!",
        POMEGRANATE_SEEDS = "It's a pome-whatsit seed.",
        POND = "I can't see the bottom!",
        POOP = "I should fill my pockets!",
        FERTILIZER = "That is definitely a bucket full of poop.",
        PUMPKIN = "It's as big as my head!",
        PUMPKINCOOKIE = "That's a pretty gourd cookie!",
        PUMPKIN_COOKED = "How did it not turn into a pie?",
        PUMPKIN_LANTERN = "Spooky!",
        PUMPKIN_SEEDS = "It's a pumpkin seed.",
        PURPLEAMULET = "It's whispering to me.",
        PURPLEGEM = "It contains the mysteries of the universe.",
        RABBIT =
        {
            GENERIC = "Hello little friend!",
            HELD = "Are you okay? I don't want to hurt you.",
        },
        RABBITHOLE =
        {
            GENERIC = "I remember being in one of these when i was younger..",
            SPRING = "NOO! I'm going to miss them.",
        },
        RAINOMETER =
        {
            GENERIC = "It measures cloudiness.",
            BURNT = "The measuring parts went up in a cloud of smoke.",
        },
        RAINCOAT = "Keeps the rain where it ought to be. Outside your body.",
        RAINHAT = "Messy hair... the terrible price of dryness.",
        RATATOUILLE = "An excellent source of fiber.",
        RAZOR = "A sharpened rock tied to a stick. For hygiene!",
        REDGEM = "It sparkles with inner warmth.",
        RED_CAP = "It smells funny.",
        RED_CAP_COOKED = "It's different now...",
        RED_MUSHROOM =
        {
            GENERIC = "It's a mushroom.",
            INGROUND = "It's sleeping.",
            PICKED = "I wonder if it will come back?",
        },
        REEDS =
        {
            BURNING = "That's really burning!",
            GENERIC = "It's a clump of reeds.",
            PICKED = "All the useful reeds have already been picked.",
        },
        RELIC = "Ancient household goods.",
        RUINS_RUBBLE = "This can be fixed.",
        RUBBLE = "Just bits and pieces of rock.",
        RESEARCHLAB =
        {
            GENERIC = "It breaks down objects into their scientific components.",
            BURNT = "It won't be doing much science now.",
        },
        RESEARCHLAB2 =
        {
            GENERIC = "It's even more science-y than the last one!",
            BURNT = "The extra science didn't keep it alive.",
        },
        RESEARCHLAB3 =
        {
            GENERIC = "What have I created?",
            BURNT = "Whatever it was, it's burnt now.",
        },
        RESEARCHLAB4 =
        {
            GENERIC = "Who would name something that?",
            BURNT = "Fire doesn't really solve naming issues...",
        },
        RESURRECTIONSTATUE =
        {
            GENERIC = "What a handsome devil!",
            BURNT = "Not much use anymore.",
        },
        RESURRECTIONSTONE = "It's always a good idea to touch base.",
        ROBIN =
        {
            GENERIC = "Does that mean winter is gone?",
            HELD = "He likes my pocket.",
        },
        ROBIN_WINTER =
        {
            GENERIC = "Life in the frozen wastes.",
            HELD = "It's so soft.",
        },
        ROBOT_PUPPET = "They're trapped!",
        ROCK_LIGHT =
        {
            GENERIC = "A crusted over lava pit.",
            OUT = "Looks fragile.",
            LOW = "The lava's crusting over.",
            NORMAL = "Nice and comfy.",
        },
        CAVEIN_BOULDER =
        {
            GENERIC = "I think I can lift this one.",
            RAISED = "It's out of reach.",
        },
        ROCK = "It wouldn't fit in my pocket.",
        PETRIFIED_TREE = "It looks scared stiff.",
        ROCK_PETRIFIED_TREE = "It looks scared stiff.",
        ROCK_PETRIFIED_TREE_OLD = "It looks scared stiff.",
        ROCK_ICE =
        {
            GENERIC = "Ice to meet you.",
            MELTED = "Won't be useful until it freezes again.",
        },
        ROCK_ICE_MELTED = "Won't be useful until it freezes again.",
        ICE = "Ice to meet you.",
        ROCKS = "We could make stuff with these.",
        ROOK = "Storm the castle!",
        ROPE = "Some short lengths of rope.",
        ROTTENEGG = "Ew! It stinks!",
        ROYAL_JELLY = "It infuses the eater with the power of science!",
        JELLYBEAN = "One part jelly, one part bean.",
        SADDLE_BASIC = "That'll allow the mounting of some smelly animal.",
        SADDLE_RACE = "This saddle really flies!",
        SADDLE_WAR = "The only problem is the saddle sores.",
        SADDLEHORN = "This could take a saddle off.",
        SALTLICK = "How many licks does it take to get to the center?",
        BRUSH = "I bet the beefalo really like this.",
		SANITYROCK =
		{
			ACTIVE = "That's a CRAZY looking rock!",
			INACTIVE = "Where did the rest of it go?",
		},
		SAPLING =
		{
			BURNING = "That's burning fast!",
			WITHERED = "It might be okay if it cooled down.",
			GENERIC = "Baby trees are so cute!",
			PICKED = "That'll teach him.",
			DISEASED = "It looks pretty sick.",
			DISEASING = "Err, something's not right.",
		},
   		SCARECROW = 
   		{
			GENERIC = "All dressed up and no where to crow.",
			BURNING = "Someone made that strawman eat crow.",
			BURNT = "Someone MURDERed that scarecrow!",
   		},
   		SCULPTINGTABLE=
   		{
			EMPTY = "We can make stone sculptures with this.",
			BLOCK = "Ready for sculpting.",
			SCULPTURE = "A masterpiece!",
			BURNT = "Burnt right down.",
   		},
        SCULPTURE_KNIGHTHEAD = "Where's the rest of it?",
		SCULPTURE_KNIGHTBODY = 
		{
			COVERED = "It's an odd marble statue.",
			UNCOVERED = "I guess he cracked under the pressure.",
			FINISHED = "At least it's back in one piece now.",
			READY = "Something's moving inside.",
		},
        SCULPTURE_BISHOPHEAD = "Is that a head?",
		SCULPTURE_BISHOPBODY = 
		{
			COVERED = "It looks old, but it feels new.",
			UNCOVERED = "There's a big piece missing.",
			FINISHED = "Now what?",
			READY = "Something's moving inside.",
		},
        SCULPTURE_ROOKNOSE = "Where did this come from?",
		SCULPTURE_ROOKBODY = 
		{
			COVERED = "It's some sort of marble statue.",
			UNCOVERED = "It's not in the best shape.",
			FINISHED = "All patched up.",
			READY = "Something's moving inside.",
		},
        GARGOYLE_HOUND = "I don't like how it's looking at me.",
        GARGOYLE_WEREPIG = "It looks very lifelike.",
		SEEDS = "Each one is a tiny mystery.",
		SEEDS_COOKED = "That cooked the life right out of 'em!",
		SEWING_KIT = "Darn it! Darn it all to heck!",
		SEWING_TAPE = "Good for mending.",
		SHOVEL = "There's a lot going on underground.",
		SILK = "It comes from a spider's butt.",
		SKELETON = "Better you than me.",
		SCORCHED_SKELETON = "Spooky.",
		SKULLCHEST = "I'm not sure if I want to open it.",
		SMALLBIRD =
		{
			GENERIC = "That's a rather small bird.",
			HUNGRY = "It looks hungry.",
			STARVING = "It must be starving.",
			SLEEPING = "It's barely making a peep.",
		},
		SMALLMEAT = "A tiny chunk of dead animal.",
		SMALLMEAT_DRIED = "A little jerky.",
		SPAT = "What a crusty looking animal.",
		SPEAR = "That's one pointy stick.",
		SPEAR_WATHGRITHR = "It feels very stabby.",
		WATHGRITHRHAT = "Pretty fancy hat, that.",
		SPIDER =
		{
			DEAD = "Ewwww!",
			GENERIC = "I hate spiders.",
			SLEEPING = "I'd better not be here when he wakes up.",
		},
		SPIDERDEN = "Sticky!",
		SPIDEREGGSACK = "I hope these don't hatch. Period.",
		SPIDERGLAND = "It has a tangy, antiseptic smell.",
		SPIDERHAT = "I hope I got all of the spider goo out of it.",
		SPIDERQUEEN = "AHHHHHHHH! That spider is huge!",
		SPIDER_WARRIOR =
		{
			DEAD = "Good riddance!",
			GENERIC = "Looks even meaner than usual.",
			SLEEPING = "I should keep my distance.",
		},
		SPOILED_FOOD = "It's a furry ball of rotten food.",
        STAGEHAND =
        {
			AWAKE = "Just keep your hand to yourself, alright?",
			HIDING = "Something's odd here, but I can't put my finger on it.",
        },
        STATUE_MARBLE = 
        {
            GENERIC = "It's a fancy marble statue.",
            TYPE1 = "Don't lose your head now!",
            TYPE2 = "Statuesque.",
            TYPE3 = "I wonder who the artist is.", --bird bath type statue
        },
		STATUEHARP = "What happened to the head?",
		STATUEMAXWELL = "He's a lot shorter in person.",
		STEELWOOL = "Scratchy metal fibers.",
		STINGER = "Looks sharp!",
		STRAWHAT = "Hats always ruin my hair.",
		STUFFEDEGGPLANT = "It's really stuffing!",
		SWEATERVEST = "This vest is dapper as all get-out.",
		REFLECTIVEVEST = "Keep off, evil sun!",
		HAWAIIANSHIRT = "It's not lab-safe!",
		TAFFY = "If I had a dentist they'd be mad I ate stuff like that.",
		TALLBIRD = "That's a tall bird!",
		TALLBIRDEGG = "Will it hatch?",
		TALLBIRDEGG_COOKED = "Delicious and nutritious.",
		TALLBIRDEGG_CRACKED =
		{
			COLD = "Is it shivering or am I?",
			GENERIC = "Looks like it's hatching!",
			HOT = "Are eggs supposed to sweat?",
			LONG = "I have a feeling this is going to take a while...",
			SHORT = "It should hatch any time now.",
		},
		TALLBIRDNEST =
		{
			GENERIC = "That's quite an egg!",
			PICKED = "The nest is empty.",
		},
		TEENBIRD =
		{
			GENERIC = "Not a very tall bird.",
			HUNGRY = "You need some food and quick, huh?",
			STARVING = "It has a dangerous look in its eye.",
			SLEEPING = "It's getting some shut-eye",
		},
		TELEPORTATO_BASE =
		{
			ACTIVE = "With this I can surely pass through space and time!",
			GENERIC = "This appears to be a nexus to another world!",
			LOCKED = "There's still something missing.",
			PARTIAL = "Soon, the invention will be complete!",
		},
		TELEPORTATO_BOX = "This may control the polarity of the whole universe.",
		TELEPORTATO_CRANK = "Tough enough to handle the most intense experiments.",
		TELEPORTATO_POTATO = "This metal potato contains great and fearful power...",
		TELEPORTATO_RING = "A ring that could focus dimensional energies.",
		TELESTAFF = "That could reveal the world.",
		TENT = 
		{
			GENERIC = "I get sort of crazy when I don't sleep.",
			BURNT = "Nothing left to sleep in.",
		},
		SIESTAHUT = 
		{
			GENERIC = "A nice place for an afternoon rest, safely out of the heat.",
			BURNT = "It won't provide much shade now.",
		},
		TENTACLE = "That looks dangerous.",
		TENTACLESPIKE = "It's pointy and slimy.",
		TENTACLESPOTS = "I think these were its genitalia.",
		TENTACLE_PILLAR = "A slimy pole.",
        TENTACLE_PILLAR_HOLE = "Seems stinky, but worth exploring.",
		TENTACLE_PILLAR_ARM = "Little slippery arms.",
		TENTACLE_GARDEN = "Yet another slimy pole.",
		TOPHAT = "What a nice hat.",
		TORCH = "Something to hold back the night.",
		TRANSISTOR = "It's whirring with electricity.",
		TRAP = "I wove it real tight.",
		TRAP_TEETH = "This is a nasty surprise.",
		TRAP_TEETH_MAXWELL = "I'll want to avoid stepping on that!",
		TREASURECHEST = 
		{
			GENERIC = "It's a tickle trunk!",
			BURNT = "That trunk was truncated.",
		},
		TREASURECHEST_TRAP = "How convenient!",
		SACRED_CHEST = 
		{
			GENERIC = "I hear whispers. It wants something.",
			LOCKED = "It's passing its judgment.",
		},
		TREECLUMP = "It's almost like someone is trying to prevent me from going somewhere.",
		
		TRINKET_1 = "Melted. Maybe Willow had some fun with them?", --Melted Marbles
		TRINKET_2 = "What's kazoo with you?", --Fake Kazoo
		TRINKET_3 = "The knot is stuck. Forever.", --Gord's Knot
		TRINKET_4 = "It must be some kind of religious artifact.", --Gnome
		TRINKET_5 = "Sadly it's too small for me to escape on.", --Toy Rocketship
		TRINKET_6 = "Their electricity carrying days are over.", --Frazzled Wires
		TRINKET_7 = "There's no time for fun and games!", --Ball and Cup
		TRINKET_8 = "Great. All of my tub stopping needs are met.", --Rubber Bung
		TRINKET_9 = "I'm more of a zipper person, myself.", --Mismatched Buttons
		TRINKET_10 = "They've quickly become Wes' favorite prop.", --Dentures
		TRINKET_11 = "Hal whispers beautiful lies to me.", --Lying Robot
		TRINKET_12 = "That's just asking to be experimented on.", --Dessicated Tentacle
		TRINKET_13 = "It must be some kind of religious artifact.", --Gnomette
		TRINKET_14 = "Now if I only had some tea...", --Leaky Teacup
		TRINKET_15 = "...Maxwell left his stuff out again.", --Pawn
		TRINKET_16 = "...Maxwell left his stuff out again.", --Pawn
		TRINKET_17 = "A horrifying utensil fusion. Maybe science *can* go too far.", --Bent Spork
		TRINKET_18 = "I wonder what it's hiding?", --Trojan Horse
		TRINKET_19 = "It doesn't spin very well.", --Unbalanced Top
		TRINKET_20 = "Wigfrid keeps jumping out and hitting me with it?!", --Backscratcher
		TRINKET_21 = "This egg beater is all bent out of shape.", --Egg Beater
		TRINKET_22 = "I have a few theories about this string.", --Frayed Yarn
		TRINKET_23 = "I can put my shoes on without help, thanks.", --Shoehorn
		TRINKET_24 = "I think Wickerbottom had a cat.", --Lucky Cat Jar
		TRINKET_25 = "It smells kind of stale.", --Air Unfreshener
		TRINKET_26 = "Food and a cup! The ultimate survival container.", --Potato Cup
		TRINKET_27 = "If you unwound it you could poke someone from really far away.", --Coat Hanger
		TRINKET_28 = "How Machiavellian.", --Rook
        TRINKET_29 = "How Machiavellian.", --Rook
        TRINKET_30 = "Honestly, he just leaves them out wherever.", --Knight
        TRINKET_31 = "Honestly, he just leaves them out wherever.", --Knight
        TRINKET_32 = "I know someone who'd have a ball with this!", --Cubic Zirconia Ball
        TRINKET_33 = "I hope this doesn't attract spiders.", --Spider Ring
        TRINKET_34 = "Let's make a wish. For science.", --Monkey Paw
        TRINKET_35 = "Hard to find a good flask around here.", --Empty Elixir
        TRINKET_36 = "I might need these after all that candy.", --Faux fangs
        TRINKET_37 = "I don't believe in the supernatural.", --Broken Stake
        TRINKET_38 = "I think it came from another world. One with grifts.", -- Binoculars Griftlands trinket
        TRINKET_39 = "I wonder where the other one is?", -- Lone Glove Griftlands trinket
        TRINKET_40 = "Holding it makes me feel like bartering.", -- Snail Scale Griftlands trinket
        TRINKET_41 = "It's a little warm to the touch.", -- Goop Canister Hot Lava trinket
        TRINKET_42 = "It's full of someone's childhood memories.", -- Toy Cobra Hot Lava trinket
        TRINKET_43= "It's not very good at jumping.", -- Crocodile Toy Hot Lava trinket
        TRINKET_44 = "It's some sort of plant specimen.", -- Broken Terrarium ONI trinket
        TRINKET_45 = "It's picking up frequencies from another world.", -- Odd Radio ONI trinket
        TRINKET_46 = "Maybe a tool for testing aerodynamics?", -- Hairdryer ONI trinket
        
        HALLOWEENCANDY_1 = "The cavities are probably worth it, right?",
        HALLOWEENCANDY_2 = "What corruption of science grew these?",
        HALLOWEENCANDY_3 = "It's... corn.",
        HALLOWEENCANDY_4 = "They wriggle on the way down.",
        HALLOWEENCANDY_5 = "My teeth are going to have something to say about this tomorrow.",
        HALLOWEENCANDY_6 = "I... don't think I'll be eating those.",
        HALLOWEENCANDY_7 = "Everyone'll be raisin' a fuss over these.",
        HALLOWEENCANDY_8 = "Only a sucker wouldn't love this.",
        HALLOWEENCANDY_9 = "Sticks to your teeth.",
        HALLOWEENCANDY_10 = "Only a sucker wouldn't love this.",
        HALLOWEENCANDY_11 = "Much better tasting than the real thing.",
        HALLOWEENCANDY_12 = "Did that candy just move?", --ONI meal lice candy
        HALLOWEENCANDY_13 = "Oh, my poor jaw.", --Griftlands themed candy
        HALLOWEENCANDY_14 = "I don't do well with spice.", --Hot Lava pepper candy
        CANDYBAG = "It's some sort of delicious pocket dimension for sugary treats.",

		HALLOWEEN_ORNAMENT_1 = "A spectornament I could hang in a tree.",
		HALLOWEEN_ORNAMENT_2 = "Completely batty decoration.",
		HALLOWEEN_ORNAMENT_3 = "This wood look good hanging somewhere.", 
		HALLOWEEN_ORNAMENT_4 = "Almost i-tentacle to the real ones.",
		HALLOWEEN_ORNAMENT_5 = "Eight-armed adornment.",
		HALLOWEEN_ORNAMENT_6 = "Everyone's raven about tree decorations these days.", 

		HALLOWEENPOTION_DRINKS_WEAK = "I was hoping for something bigger.",
		HALLOWEENPOTION_DRINKS_POTENT = "A potent potion.",
        HALLOWEENPOTION_BRAVERY = "Full of grit.",
		HALLOWEENPOTION_MOON = "Infused with transforming such-and-such.",
		HALLOWEENPOTION_FIRE_FX = "Crystallized inferno.", 
		MADSCIENCE_LAB = "Sanity is a small price to pay for science!",
		LIVINGTREE_ROOT = "Something's in there! I'll have to root it out.", 
		LIVINGTREE_SAPLING = "It'll grow up big and horrifying.",

        DRAGONHEADHAT = "So who gets to be the head?",
        DRAGONBODYHAT = "I'm middling on this middle piece.",
        DRAGONTAILHAT = "Someone has to bring up the rear.",
        PERDSHRINE =
        {
            GENERIC = "I feel like it wants something.",
            EMPTY = "I've got to plant something there.",
            BURNT = "That won't do at all.",
        },
        REDLANTERN = "This lantern feels more special than the others.",
        LUCKY_GOLDNUGGET = "What a lucky find!",
        FIRECRACKERS = "Filled with explosion science!",
        PERDFAN = "It's inordinately large.",
        REDPOUCH = "Is there something inside?",
        WARGSHRINE = 
        {
            GENERIC = "I should make something fun.",
            EMPTY = "I need to put a torch in it.",
            BURNING = "I should make something fun.", --for willow to override
            BURNT = "It burned down.",
        },
        CLAYWARG = 
        {
        	GENERIC = "A terror cotta monster!",
        	STATUE = "Did it just move?",
        },
        CLAYHOUND = 
        {
        	GENERIC = "It's been unleashed!",
        	STATUE = "It looks so real.",
        },
        HOUNDWHISTLE = "This'd stop a dog in its tracks.",
        CHESSPIECE_CLAYHOUND = "That thing's the leashed of my worries.",
        CHESSPIECE_CLAYWARG = "And I didn't even get eaten!",

		PIGSHRINE =
		{
            GENERIC = "More stuff to make.",
            EMPTY = "It's hungry for meat.",
            BURNT = "Burnt out.",
		},
		PIG_TOKEN = "This looks important.",
		PIG_COIN = "This'll pay off in a fight.",
		YOTP_FOOD1 = "A feast fit for me.",
		YOTP_FOOD2 = "A meal only a beast would love.",
		YOTP_FOOD3 = "Nothing fancy.",

		PIGELITE1 = "What are you looking at?", --BLUE
		PIGELITE2 = "He's got gold fever!", --RED
		PIGELITE3 = "Here's mud in your eye!", --WHITE
		PIGELITE4 = "Wouldn't you rather hit someone else?", --GREEN

		PIGELITEFIGHTER1 = "What are you looking at?", --BLUE
		PIGELITEFIGHTER2 = "He's got gold fever!", --RED
		PIGELITEFIGHTER3 = "Here's mud in your eye!", --WHITE
		PIGELITEFIGHTER4 = "Wouldn't you rather hit someone else?", --GREEN

		BISHOP_CHARGE_HIT = "Ow!",
		TRUNKVEST_SUMMER = "Wilderness casual.",
		TRUNKVEST_WINTER = "Winter survival gear.",
		TRUNK_COOKED = "Somehow even more nasal than before.",
		TRUNK_SUMMER = "A light breezy trunk.",
		TRUNK_WINTER = "A thick, hairy trunk.",
		TUMBLEWEED = "Who knows what that tumbleweed has picked up.",
		TURKEYDINNER = "Mmmm.",
		TWIGS = "It's a bunch of small twigs.",
		UMBRELLA = "I always hate when my hair gets wet and poofy.",
		GRASS_UMBRELLA = "My hair looks good wet... it's when it dries that's the problem.",
		UNIMPLEMENTED = "It doesn't look finished! It could be dangerous.",
		WAFFLES = "I'm waffling on whether it needs more syrup.",
		WALL_HAY = 
		{	
			GENERIC = "Hmmmm. I guess that'll have to do.",
			BURNT = "That won't do at all.",
		},
		WALL_HAY_ITEM = "This seems like a bad idea.",
		WALL_STONE = "That's a nice wall.",
		WALL_STONE_ITEM = "They make me feel so safe.",
		WALL_RUINS = "An ancient piece of wall.",
		WALL_RUINS_ITEM = "A solid piece of history.",
		WALL_WOOD = 
		{
			GENERIC = "Pointy!",
			BURNT = "Burnt!",
		},
		WALL_WOOD_ITEM = "Pickets!",
		WALL_MOONROCK = "Spacey and smooth!",
		WALL_MOONROCK_ITEM = "Very light, but surprisingly tough.",
		FENCE = "It's just a wood fence.",
        FENCE_ITEM = "All we need to build a nice, sturdy fence.",
        FENCE_GATE = "It opens. And closes sometimes, too.",
        FENCE_GATE_ITEM = "All we need to build a nice, sturdy gate.",
		WALRUS = "Walruses are natural predators.",
		WALRUSHAT = "It's covered with walrus hairs.",
		WALRUS_CAMP =
		{
			EMPTY = "Looks like somebody was camping here.",
			GENERIC = "It looks warm and cozy inside.",
		},
		WALRUS_TUSK = "I'm sure I'll find a use for it eventually.",
		WARDROBE = 
		{
			GENERIC = "It holds dark, forbidden secrets...",
            BURNING = "That's burning fast!",
			BURNT = "It's out of style now.",
		},
		WARG = "You might be something to reckon with, big dog.",
		WASPHIVE = "I think those bees are mad.",
		WATERBALLOON = "What a scientific marvel!",
		WATERMELON = "Sticky sweet.",
		WATERMELON_COOKED = "Juicy and warm.",
		WATERMELONHAT = "Let the juice run down your face.",
		WAXWELLJOURNAL = "Spooky.",
		WETGOOP = "It tastes like nothing.",
        WHIP = "Nothing like loud noises to help keep the peace.",
		WINTERHAT = "It'll be good for when winter comes.",
		WINTEROMETER = 
		{
			GENERIC = "Mercurial.",
			BURNT = "Its measuring days are over.",
		},

        WINTER_TREE =
        {
            BURNT = "That puts a damper on the festivities.",
            BURNING = "That was a mistake, I think.",
            CANDECORATE = "Happy Winter's Feast!",
            YOUNG = "It's almost Winter's Feast!",
        },
		WINTER_TREESTAND = 
		{
			GENERIC = "I need a pine cone for that.",
            BURNT = "That puts a damper on the festivities.",
		},
        WINTER_ORNAMENT = "Every scientist appreciates a good bauble.",
        WINTER_ORNAMENTLIGHT = "A tree's not complete without some electricity.",
        WINTER_ORNAMENTBOSS = "This one is especially impressive.",
		WINTER_ORNAMENTFORGE = "I should hang this one over a fire.",
		WINTER_ORNAMENTGORGE = "For some reason it makes me hungry.",

        WINTER_FOOD1 = "The anatomy's not right, but I'll overlook it.", --gingerbread cookie
        WINTER_FOOD2 = "I'm going to eat forty. For science.", --sugar cookie
        WINTER_FOOD3 = "A Yuletide toothache waiting to happen.", --candy cane
        WINTER_FOOD4 = "That experiment may have been a tiny bit unethical.", --fruitcake
        WINTER_FOOD5 = "It's nice to eat something other than berries for once.", --yule log cake
        WINTER_FOOD6 = "I'm puddin' that straight in my mouth!", --plum pudding
        WINTER_FOOD7 = "It's a hollowed apple filled with yummy juice.", --apple cider
        WINTER_FOOD8 = "How does it stay warm? A thermodynamical mug?", --hot cocoa
        WINTER_FOOD9 = "Can science explain why it tastes so good?", --eggnog

        KLAUS = "What on earth is that thing!",
        KLAUS_SACK = "We should definitely open that.",
		KLAUSSACKKEY = "It's really fancy for a deer antler.",
		WORMHOLE =
		{
			GENERIC = "Soft and undulating.",
			OPEN = "Science compels me to jump in.",
		},
		WORMHOLE_LIMITED = "Guh, that thing looks worse off than usual.",
		ACCOMPLISHMENT_SHRINE = "I want to use it, and I want the world to know that I did.",        
		LIVINGTREE = "Is it watching me?",
		ICESTAFF = "It's cold to the touch.",
		REVIVER = "The beating of this hideous heart will bring a ghost back to life!",
		SHADOWHEART = "The power of science must have reanimated it...",
        ATRIUM_RUBBLE = 
        {
			LINE_1 = "It depicts an old civilization. The people look hungry and scared.",
			LINE_2 = "This tablet is too worn to make out.",
			LINE_3 = "Something dark creeps over the city and its people.",
			LINE_4 = "The people are shedding their skins. They look different underneath.",
			LINE_5 = "It shows a massive, technologically advanced city.",
		},
        ATRIUM_STATUE = "It doesn't seem fully real.",
        ATRIUM_LIGHT = 
        {
			ON = "A truly unsettling light.",
			OFF = "Something must power it.",
		},
        ATRIUM_GATE =
        {
			ON = "Back in working order.",
			OFF = "The essential components are still intact.",
			CHARGING = "It's gaining power.",
			DESTABILIZING = "The gateway is destabilizing.",
			COOLDOWN = "It needs time to recover. Me too.",
        },
        ATRIUM_KEY = "There is power emanating from it.",
		LIFEINJECTOR = "A scientific breakthrough! The cure!",
		SKELETON_PLAYER =
		{
			MALE = "%s must've died performing an experiment with %s.",
			FEMALE = "%s must've died performing an experiment with %s.",
			ROBOT = "%s must've died performing an experiment with %s.",
			DEFAULT = "%s must've died performing an experiment with %s.",
		},
		HUMANMEAT = "Flesh is flesh. Where do I draw the line?",
		HUMANMEAT_COOKED = "Cooked nice and pink, but still morally gray.",
		HUMANMEAT_DRIED = "Letting it dry makes it not come from a human, right?",
		ROCK_MOON = "That rock came from the moon.",
		MOONROCKNUGGET = "That rock came from the moon.",
		MOONROCKCRATER = "I should stick something shiny in it. For research.",
		MOONROCKSEED = "There's science inside!",

        REDMOONEYE = "It can see and be seen for miles!",
        PURPLEMOONEYE = "Makes a good marker, but I wish it'd stop looking at me.",
        GREENMOONEYE = "That'll keep a watchful eye on the place.",
        ORANGEMOONEYE = "No one could get lost with that thing looking out for them.",
        YELLOWMOONEYE = "That ought to show everyone the way.",
        BLUEMOONEYE = "It's always smart to keep an eye out.",

        --Arena Event
        LAVAARENA_BOARLORD = "That's the guy in charge here.",
        BOARRIOR = "You sure are big!",
        BOARON = "I can take him!",
        PEGHOOK = "That spit is corrosive!",
        TRAILS = "He's got a strong arm on him.",
        TURTILLUS = "Its shell is so spiky!",
        SNAPPER = "This one's got bite.",
		RHINODRILL = "He's got a nose for this kind of work.",
		BEETLETAUR = "I can smell him from here!",

        LAVAARENA_PORTAL = 
        {
            ON = "I'll just be going now.",
            GENERIC = "That's how we got here. Hopefully how we get back, too.",
        },
        LAVAARENA_KEYHOLE = "It needs a key.",
		LAVAARENA_KEYHOLE_FULL = "That should do it.",
        LAVAARENA_BATTLESTANDARD = "Everyone, break the Battle Standard!",
        LAVAARENA_SPAWNER = "This is where those enemies are coming from.",

        HEALINGSTAFF = "It conducts regenerative energy.",
        FIREBALLSTAFF = "It calls a meteor from above.",
        HAMMER_MJOLNIR = "It's a heavy hammer for hitting things.",
        SPEAR_GUNGNIR = "I could do a quick charge with that.",
        BLOWDART_LAVA = "That's a weapon I could use from range.",
        BLOWDART_LAVA2 = "It uses a strong blast of air to propel a projectile.",
        LAVAARENA_LUCY = "That weapon's for throwing.",
        WEBBER_SPIDER_MINION = "I guess they're fighting for us.",
        BOOK_FOSSIL = "This'll keep those monsters held for a little while.",
		LAVAARENA_BERNIE = "He might make a good distraction for us.",
		SPEAR_LANCE = "It gets to the point.",
		BOOK_ELEMENTAL = "I can't make out the text.",
		LAVAARENA_ELEMENTAL = "It's a rock monster!",

   		LAVAARENA_ARMORLIGHT = "Light, but not very durable.",
		LAVAARENA_ARMORLIGHTSPEED = "Lightweight and designed for mobility.",
		LAVAARENA_ARMORMEDIUM = "It offers a decent amount of protection.",
		LAVAARENA_ARMORMEDIUMDAMAGER = "That could help me hit a little harder.",
		LAVAARENA_ARMORMEDIUMRECHARGER = "I'd have energy for a few more stunts wearing that.",
		LAVAARENA_ARMORHEAVY = "That's as good as it gets.",
		LAVAARENA_ARMOREXTRAHEAVY = "This armor has been petrified for maximum protection.",

		LAVAARENA_FEATHERCROWNHAT = "Those fluffy feathers make me want to run!",
        LAVAARENA_HEALINGFLOWERHAT = "The blossom interacts well with healing magic.",
        LAVAARENA_LIGHTDAMAGERHAT = "My strikes would hurt a little more wearing that.",
        LAVAARENA_STRONGDAMAGERHAT = "It looks like it packs a wallop.",
        LAVAARENA_TIARAFLOWERPETALSHAT = "Looks like it amplifies healing expertise.",
        LAVAARENA_EYECIRCLETHAT = "It has a gaze full of science.",
        LAVAARENA_RECHARGERHAT = "Those crystals will quickened my abilities.",
        LAVAARENA_HEALINGGARLANDHAT = "This garland will restore a bit of my vitality.",
        LAVAARENA_CROWNDAMAGERHAT = "That could cause some major destruction.",

		LAVAARENA_ARMOR_HP = "That should keep me safe.",

		LAVAARENA_FIREBOMB = "It smells like brimstone.",
		LAVAARENA_HEAVYBLADE = "A sharp looking instrument.",

        --Quagmire
        QUAGMIRE_ALTAR = 
        {
        	GENERIC = "We'd better start cooking some offerings.",
        	FULL = "It's in the process of digestinating.",
    	},
		QUAGMIRE_ALTAR_STATUE1 = "It's an old statue.",
		QUAGMIRE_PARK_FOUNTAIN = "Been a long time since it was hooked up to water.",
		
        QUAGMIRE_HOE = "It's a farming instrument.",
        
        QUAGMIRE_TURNIP = "It's a raw turnip.",
        QUAGMIRE_TURNIP_COOKED = "Cooking is science in practice.",
        QUAGMIRE_TURNIP_SEEDS = "A handful of odd seeds.",
        
        QUAGMIRE_GARLIC = "The number one breath enhancer.",
        QUAGMIRE_GARLIC_COOKED = "Perfectly browned.",
        QUAGMIRE_GARLIC_SEEDS = "A handful of odd seeds.",
        
        QUAGMIRE_ONION = "Looks crunchy.",
        QUAGMIRE_ONION_COOKED = "A successful chemical reaction.",
        QUAGMIRE_ONION_SEEDS = "A handful of odd seeds.",
        
        QUAGMIRE_POTATO = "The apples of the earth.",
        QUAGMIRE_POTATO_COOKED = "A successful temperature experiment.",
        QUAGMIRE_POTATO_SEEDS = "A handful of odd seeds.",
        
        QUAGMIRE_TOMATO = "It's red because it's full of science.",
        QUAGMIRE_TOMATO_COOKED = "Cooking's easy if you understand chemistry.",
        QUAGMIRE_TOMATO_SEEDS = "A handful of odd seeds.",
        
        QUAGMIRE_FLOUR = "Ready for baking.",
        QUAGMIRE_WHEAT = "It looks a bit grainy.",
        QUAGMIRE_WHEAT_SEEDS = "A handful of odd seeds.",
        --NOTE: raw/cooked carrot uses regular carrot strings
        QUAGMIRE_CARROT_SEEDS = "A handful of odd seeds.",
        
        QUAGMIRE_ROTTEN_CROP = "I don't think the altar will want that.",
        
		QUAGMIRE_SALMON = "Mm, fresh fish.",
		QUAGMIRE_SALMON_COOKED = "Ready for the dinner table.",
		QUAGMIRE_CRABMEAT = "No imitations here.",
		QUAGMIRE_CRABMEAT_COOKED = "I can put a meal together in a pinch.",
        QUAGMIRE_POT = "This one holds more ingredients.",
        QUAGMIRE_POT_SMALL = "Let's get cooking!",
        QUAGMIRE_POT_HANGER_ITEM = "For suspension-based cookery.",
		QUAGMIRE_SUGARWOODTREE = 
		{
			GENERIC = "It's full of delicious, delicious sap.",
			STUMP = "Where'd the tree go? I'm stumped.",
			TAPPED_EMPTY = "Here sappy, sappy, sap.",
			TAPPED_READY = "Sweet golden sap.",
			TAPPED_BUGS = "That's how you get ants.",
			WOUNDED = "It looks ill.",
		},
		QUAGMIRE_SPOTSPICE_SHRUB = 
		{
			GENERIC = "It reminds me of those tentacle monsters.",
			PICKED = "I can't get anymore out of that shrub.",
		},
		QUAGMIRE_SPOTSPICE_SPRIG = "I could grind it up to make a spice.",
		QUAGMIRE_SPOTSPICE_GROUND = "Flavorful.",
		QUAGMIRE_SAPBUCKET = "We can use it to gather sap from the trees.",
		QUAGMIRE_SAP = "It tastes sweet.",
		QUAGMIRE_SALT_RACK =
		{
			READY = "Salt has gathered on the rope.",
			GENERIC = "Science takes time.",
		},
		
		QUAGMIRE_POND_SALT = "A little salty spring.",
		QUAGMIRE_SALT_RACK_ITEM = "For harvesting salt from the pond.",

		QUAGMIRE_SAFE = 
		{
			GENERIC = "It's a safe. For keeping things safe.",
			LOCKED = "It won't open without the key.",
		},

		QUAGMIRE_KEY = "Safe bet this'll come in handy.",
		QUAGMIRE_KEY_PARK = "I'll park it in my pocket until I get to the park.",
        QUAGMIRE_PORTAL_KEY = "This looks science-y.",

		
		QUAGMIRE_MUSHROOMSTUMP =
		{
			GENERIC = "Are those mushrooms? I'm stumped.",
			PICKED = "I don't think it's growing back.",
		},
		QUAGMIRE_MUSHROOMS = "These are edible mushrooms.",
        QUAGMIRE_MEALINGSTONE = "The daily grind.",
		QUAGMIRE_PEBBLECRAB = "That rock's alive!",

		
		QUAGMIRE_RUBBLE_CARRIAGE = "On the road to nowhere.",
        QUAGMIRE_RUBBLE_CLOCK = "Someone beat the clock. Literally.",
        QUAGMIRE_RUBBLE_CATHEDRAL = "Preyed upon.",
        QUAGMIRE_RUBBLE_PUBDOOR = "No longer a-door-able.",
        QUAGMIRE_RUBBLE_ROOF = "Someone hit the roof.",
        QUAGMIRE_RUBBLE_CLOCKTOWER = "That clock's been punched.",
        QUAGMIRE_RUBBLE_BIKE = "Must have mis-spoke.",
        QUAGMIRE_RUBBLE_HOUSE =
        {
            "No one's here.",
            "Something destroyed this town.",
            "I wonder who they angered.",
        },
        QUAGMIRE_RUBBLE_CHIMNEY = "Something put a damper on that chimney.",
        QUAGMIRE_RUBBLE_CHIMNEY2 = "Something put a damper on that chimney.",
        QUAGMIRE_MERMHOUSE = "What an ugly little house.",
        QUAGMIRE_SWAMPIG_HOUSE = "It's seen better days.",
        QUAGMIRE_SWAMPIG_HOUSE_RUBBLE = "Some pig's house was ruined.",
        QUAGMIRE_SWAMPIGELDER =
        {
            GENERIC = "I guess you're in charge around here?",
            SLEEPING = "It's sleeping, for now.",
        },
        QUAGMIRE_SWAMPIG = "It's a super hairy pig.",
        
        QUAGMIRE_PORTAL = "Another dead end.",
        QUAGMIRE_SALTROCK = "Salt. The tastiest mineral.",
        QUAGMIRE_SALT = "It's full of salt.",
        --food--
        QUAGMIRE_FOOD_BURNT = "That one was an experiment.",
        QUAGMIRE_FOOD =
        {
        	GENERIC = "I should offer it on the Altar of Gnaw.",
            MISMATCH = "That's not what it wants.",
            MATCH = "Science says this will appease the sky God.",
            MATCH_BUT_SNACK = "It's more of a light snack, really.",
        },
        
        QUAGMIRE_FERN = "Probably chock full of vitamins.",
        QUAGMIRE_FOLIAGE_COOKED = "We cooked the foliage.",
        QUAGMIRE_COIN1 = "I'd like more than a penny for my thoughts.",
        QUAGMIRE_COIN2 = "A decent amount of coin.",
        QUAGMIRE_COIN3 = "Seems valuable.",
        QUAGMIRE_COIN4 = "We can use these to reopen the Gateway.",
        QUAGMIRE_GOATMILK = "Good if you don't think about where it came from.",
        QUAGMIRE_SYRUP = "Adds sweetness to the mixture.",
        QUAGMIRE_SAP_SPOILED = "Might as well toss it on the fire.",
        QUAGMIRE_SEEDPACKET = "Sow what?",
        
        QUAGMIRE_POT = "This pot holds more ingredients.",
        QUAGMIRE_POT_SMALL = "Let's get cooking!",
        QUAGMIRE_POT_SYRUP = "I need to sweeten this pot.",
        QUAGMIRE_POT_HANGER = "It has hang-ups.",
        QUAGMIRE_POT_HANGER_ITEM = "For suspension-based cookery.",
        QUAGMIRE_GRILL = "Now all I need is a backyard to put it in.",
        QUAGMIRE_GRILL_ITEM = "I'll have to grill someone about this.",
        QUAGMIRE_GRILL_SMALL = "Barbecurious.",
        QUAGMIRE_GRILL_SMALL_ITEM = "For grilling small meats.",
        QUAGMIRE_OVEN = "It needs ingredients to make the science work.",
        QUAGMIRE_OVEN_ITEM = "For scientifically burning things.",
        QUAGMIRE_CASSEROLEDISH = "A dish for all seasonings.",
        QUAGMIRE_CASSEROLEDISH_SMALL = "For making minuscule motleys.",
        QUAGMIRE_PLATE_SILVER = "A silver plated plate.",
        QUAGMIRE_BOWL_SILVER = "A bright bowl.",
        QUAGMIRE_CRATE = "Kitchen stuff.",
        
        QUAGMIRE_MERM_CART1 = "Any science in there?", --sammy's wagon
        QUAGMIRE_MERM_CART2 = "I could use some stuff.", --pipton's cart
        QUAGMIRE_PARK_ANGEL = "Take that, creature!",
        QUAGMIRE_PARK_ANGEL2 = "So lifelike.",
        QUAGMIRE_PARK_URN = "Ashes to ashes.",
        QUAGMIRE_PARK_OBELISK = "A monumental monument.",
        QUAGMIRE_PARK_GATE =
        {
            GENERIC = "Turns out a key was the key to getting in.",
            LOCKED = "Locked tight.",
        },
        QUAGMIRE_PARKSPIKE = "The scientific term is: \"Sharp pointy thing\".",
        QUAGMIRE_CRABTRAP = "A crabby trap.",
        QUAGMIRE_TRADER_MERM = "Maybe they'd be willing to trade.",
        QUAGMIRE_TRADER_MERM2 = "Maybe they'd be willing to trade.",
        
        QUAGMIRE_GOATMUM = "Reminds me of my old nanny.",
        QUAGMIRE_GOATKID = "This goat's much smaller.",
        QUAGMIRE_PIGEON =
        {
            DEAD = "They're dead.",
            GENERIC = "He's just winging it.",
            SLEEPING = "It's sleeping, for now.",
        },
        QUAGMIRE_LAMP_POST = "Huh. Reminds me of home.",

        QUAGMIRE_BEEFALO = "Science says it should have died by now.",
        QUAGMIRE_SLAUGHTERTOOL = "Laboratory tools for surgical butchery.",

        QUAGMIRE_SAPLING = "I can't get anything else out of that.",
        QUAGMIRE_BERRYBUSH = "Those berries are all gone.",

        QUAGMIRE_ALTAR_STATUE2 = "What are you looking at?",
        QUAGMIRE_ALTAR_QUEEN = "A monumental monument.",
        QUAGMIRE_ALTAR_BOLLARD = "As far as posts go, this one is adequate.",
        QUAGMIRE_ALTAR_IVY = "Kind of clingy.",

        QUAGMIRE_LAMP_SHORT = "Enlightening.",

        --v2 Winona
        WINONA_CATAPULT = 
        {
        	GENERIC = "She's made a sort of automatic defense system.",
        	OFF = "It needs some electricity.",
        	BURNING = "It's on fire!",
        	BURNT = "Science couldn't save it.",
        },
        WINONA_SPOTLIGHT = 
        {
        	GENERIC = "What an ingenious idea!",
        	OFF = "It needs some electricity.",
        	BURNING = "It's on fire!",
        	BURNT = "Science couldn't save it.",
        },
        WINONA_BATTERY_LOW = 
        {
        	GENERIC = "Looks science-y. How does it work?",
        	LOWPOWER = "It's getting low on power.",
        	OFF = "I could get it working, if Winona's busy.",
        	BURNING = "It's on fire!",
        	BURNT = "Science couldn't save it.",
        },
        WINONA_BATTERY_HIGH = 
        {
        	GENERIC = "Hey! That's not science!",
        	LOWPOWER = "It'll turn off soon.",
        	OFF = "Science beats magic, every time.",
        	BURNING = "It's on fire!",
        	BURNT = "Science couldn't save it.",
        },

        --Wormwood
        COMPOSTWRAP = "Wormwood offered me a bite, but I respectfully declined.",
        ARMOR_BRAMBLE = "The best offense is a good defense.",
        TRAP_BRAMBLE = "It'd really poke whoever stepped on it.",

        BOATFRAGMENT03 = "Not much left of it.",
        BOATFRAGMENT04 = "Not much left of it.",
        BOATFRAGMENT05 = "Not much left of it.",
		BOAT_LEAK = "I should patch that up before we sink.",
        MAST = "Avast! A mast!",
        SEASTACK = "It's a rock.",
        FISHINGNET = "Nothing but net.",
        ANTCHOVIES = "Yeesh. Can I toss it back?",
        STEERINGWHEEL = "I could have been a sailor in another life.",
        ANCHOR = "I wouldn't want my boat to float away.",
        BOATPATCH = "Just in case of disaster.",
        DRIFTWOOD_TREE = 
        {
            BURNING = "That driftwood's burning!",
            BURNT = "Doesn't look very useful anymore.",
            CHOPPED = "There might still be something worth digging up.",
            GENERIC = "A dead tree that washed up on shore.",
        },

        DRIFTWOOD_LOG = "It floats on water.",

        MOON_TREE = 
        {
            BURNING = "The tree is burning!",
            BURNT = "The tree burned down.",
            CHOPPED = "That was a pretty thick tree.",
            GENERIC = "I didn't know trees grew on the moon.",
        },
		MOON_TREE_BLOSSOM = "It fell from the moon tree.",

        MOONBUTTERFLY = 
        {
        	GENERIC = "My vast scientific knowledge tells me it's... a moon butterfly.",
        	HELD = "I've got you now.",
        },
		MOONBUTTERFLYWINGS = "We're really winging it now.",
        MOONBUTTERFLY_SAPLING = "A moth turned into a tree? Lunacy!",
        ROCK_AVOCADO_FRUIT = "I'd shatter my teeth on that.",
        ROCK_AVOCADO_FRUIT_RIPE = "Uncooked stone fruit is the pits.",
        ROCK_AVOCADO_FRUIT_RIPE_COOKED = "It's actually soft enough to eat now.",
        ROCK_AVOCADO_FRUIT_SPROUT = "It's growing.",
        ROCK_AVOCADO_BUSH = 
        {
        	BARREN = "Its fruit growing days are over.",
			WITHERED = "It's pretty hot out.",
			GENERIC = "It's a bush... from the moon!",
			PICKED = "It'll take awhile to grow more fruit.",
			DISEASED = "It looks pretty sick.",
            DISEASING = "Err, something's not right.",
			BURNING = "It's burning!",
		},
        DEAD_SEA_BONES = "That's what they get for coming up on land.",
        HOTSPRING = 
        {
        	GENERIC = "If only I could soak my weary bones.",
        	BOMBED = "Just a simple chemical reaction.",
        	GLASS = "Water turns to glass under the moon. That's just science.",
			EMPTY = "I'll just have to wait for it to fill up again.",
        },
        MOONGLASS = "It's very sharp.",
        MOONGLASS_ROCK = "I can practically see my reflection in it.",
        BATHBOMB = "It's just textbook chemistry.",
        TRAP_STARFISH =
        {
            GENERIC = "Aw, what a cute little starfish!",
            CLOSED = "It tried to chomp me!",
        },
        DUG_TRAP_STARFISH = "It's not fooling anyone now.",
        SPIDER_MOON = 
        {
        	GENERIC = "Oh good. The moon mutated it.",
        	SLEEPING = "Thank science, it stopped moving.",
        	DEAD = "Is it really dead?",
        },
        MOONSPIDERDEN = "That's not a normal spider den.",
		FRUITDRAGON =
		{
			GENERIC = "It's cute, but it's not ripe yet.",
			RIPE = "I think it's ripe now.",
			SLEEPING = "It's snoozing.",
		},
        PUFFIN =
        {
            GENERIC = "I've never seen a live puffin before!",
            HELD = "Catching one ain't puffin to brag about.",
            SLEEPING = "Peacefully huffin' and puffin'.",
        },

		MOONGLASSAXE = "I've made it extra effective.",
		GLASSCUTTER = "I'm not really cut out for fighting.",

        ICEBERG =
        {
            GENERIC = "Let's steer clear of that.",
            MELTED = "It's completely melted.",
        },
        ICEBERG_MELTED = "It's completely melted.",

        MINIFLARE = "I can light it to let everyone know I'm here.",

		MOON_FISSURE = 
		{
			GENERIC = "My brain pulses with peace and terror.", 
			NOLIGHT = "The cracks in this place are starting to show.",
		},
        MOON_ALTAR =
        {
            MOON_ALTAR_WIP = "It wants to be finished.",
            GENERIC = "Hm? What did you say?",
        },

        MOON_ALTAR_IDOL = "I feel compelled to carry it somewhere.",
        MOON_ALTAR_GLASS = "It doesn't want to be on the ground.",
        MOON_ALTAR_SEED = "It wants me to give it a home.",

        MOON_ALTAR_ROCK_IDOL = "There's something trapped inside.",
        MOON_ALTAR_ROCK_GLASS = "There's something trapped inside.",
        MOON_ALTAR_ROCK_SEED = "There's something trapped inside.",

        SEAFARING_PROTOTYPER =
        {
            GENERIC = "I think tanks are in order.",
            BURNT = "The science has been lost to sea.",
        },
        BOAT_ITEM = "It would be nice to do some experiments on the water.",
        STEERINGWHEEL_ITEM = "That's going to be the steering wheel.",
        ANCHOR_ITEM = "Now I can build an anchor.",
        MAST_ITEM = "Now I can build a mast.",
        MUTATEDHOUND = 
        {
        	DEAD = "Now I can breathe easy.",
        	GENERIC = "Science save us!",
        	SLEEPING = "I have a very strong desire to run.",
        },

        MUTATED_PENGUIN = 
        {
			DEAD = "That's the end of that.",
			GENERIC = "That thing's terrifying!",
			SLEEPING = "Thank goodness. It's sleeping.",
		},
        CARRAT = 
        {
        	DEAD = "That's the end of that.",
        	GENERIC = "Are carrots supposed to have legs?",
        	HELD = "You're kind of ugly up close.",
        	SLEEPING = "It's almost cute.",
        },

		BULLKELP_PLANT = 
        {
            GENERIC = "Welp. It's kelp.",
            PICKED = "I just couldn't kelp myself.",
        },
		BULLKELP_ROOT = "I can plant it in deep water.",
        KELPHAT = "Sometimes you have to feel worse to feel better.",
		KELP = "It gets my pockets all wet and gross.",
		KELP_COOKED = "It's closer to a liquid than a solid.",
		KELP_DRIED = "The sodium content's kinda high.",

		GESTALT = "They're promising me... knowledge.",

		COOKIECUTTER = "I don't like the way it's looking at my boat...",
		COOKIECUTTERSHELL = "A shell of its former self.",
		COOKIECUTTERHAT = "At least my hair will stay dry.",
		SALTSTACK =
		{
			GENERIC = "Are those natural formations?",
			MINED_OUT = "It's mined... it's all mined!",
			GROWING = "I guess it just grows like that.",
		},
		SALTROCK = "Science compels me to lick it.",
		SALTBOX = "Just the cure for spoiling food!",

        MALBATROSS = "A fowl beast indeed!",
        MALBATROSS_FEATHER = "Plucked from a fine feathered fiend.",
        MALBATROSS_BEAK = "Smells fishy.",
        MAST_MALBATROSS_ITEM = "It's lighter than it looks.",
        MAST_MALBATROSS = "Spread my wings and sail away!",
		MALBATROSS_FEATHERED_WEAVE = "I'm making a quill-t!",

        WALKINGPLANK = "Couldn't we have just made a lifeboat?",
        OAR = "Manual ship acceleration.",
		OAR_DRIFTWOOD = "Manual ship acceleration.",

		----------------------- ROT STRINGS GO ABOVE HERE ------------------

        --Wortox
        WORTOX_SOUL = "only_used_by_wortox", --only wortox can inspect souls

        PORTABLECOOKPOT_ITEM =
        {
            GENERIC = "Now we're cookin'!",
            DONE = "Now we're done cookin'!",

			COOKING_LONG = "That meal is going to take a while.",
			COOKING_SHORT = "It'll be ready in no-time!",
			EMPTY = "I bet there's nothing in there.",
        },
        
        PORTABLEBLENDER_ITEM = "It mixes all the food.",
        PORTABLESPICER_ITEM =
        {
            GENERIC = "This will spice things up.",
            DONE = "Should make things a little tastier.",
        },
        SPICEPACK = "A breakthrough in culinary science!",
        SPICE_GARLIC = "A powerfully potent powder.",
        SPICE_SUGAR = "Sweet! It's sweet!",
        SPICE_CHILI = "A flagon of fiery fluid.",
        SPICE_SALT = "A little sodium's good for the heart.",
        MONSTERTARTARE = "There's got to be something else to eat around here.",
        FRESHFRUITCREPES = "Sugary fruit! Part of a balanced breakfast.",
        FROGFISHBOWL = "Is that just... frogs stuffed inside a fish?",
        POTATOTORNADO = "Potato, scientifically infused with the power of a tornado!",
        DRAGONCHILISALAD = "I hope I can handle the spice level.",
        GLOWBERRYMOUSSE = "Warly sure can cook.",
        VOLTGOATJELLY = "It's shockingly delicious.",
        NIGHTMAREPIE = "It's a little spooky.",
        BONESOUP = "No bones about it, Warly can cook.",
        MASHEDPOTATOES = "I've heard cooking is basically chemistry. I should try it.",
        POTATOSOUFFLE = "I forgot what good food tasted like.",
        MOQUECA = "He's as talented a chef as I am a scientist.",
        GAZPACHO = "How in science does it taste so good?",
        ASPARAGUSSOUP = "Smells like it tastes.",
        VEGSTINGER = "Can you use the celery as a straw?",
        BANANAPOP = "No, not brain freeze! I need that for science!",
        CEVICHE = "Can I get a bigger bowl? This one looks a little shrimpy.",
        SALSA = "So... hot...!",
        PEPPERPOPPER = "What a mouthful!",

        TURNIP = "It's a raw turnip.",
        TURNIP_COOKED = "Cooking is science in practice.",
        TURNIP_SEEDS = "A handful of odd seeds.",
        
        GARLIC = "The number one breath enhancer.",
        GARLIC_COOKED = "Perfectly browned.",
        GARLIC_SEEDS = "A handful of odd seeds.",
        
        ONION = "Looks crunchy.",
        ONION_COOKED = "A successful chemical reaction.",
        ONION_SEEDS = "A handful of odd seeds.",
        
        POTATO = "The apples of the earth.",
        POTATO_COOKED = "A successful temperature experiment.",
        POTATO_SEEDS = "A handful of odd seeds.",
        
        TOMATO = "It's red because it's full of science.",
        TOMATO_COOKED = "Cooking's easy if you understand chemistry.",
        TOMATO_SEEDS = "A handful of odd seeds.",

        ASPARAGUS = "A vegetable.", 
        ASPARAGUS_COOKED = "Science says it's good for me.",
        ASPARAGUS_SEEDS = "It's asparagus seeds.",

        PEPPER = "Nice and spicy.",
        PEPPER_COOKED = "It was already hot to begin with.",
        PEPPER_SEEDS = "A handful of seeds.",

        WEREITEM_BEAVER = "I guess science works differently up North.",
        WEREITEM_GOOSE = "That thing's giving ME goosebumps!",
        WEREITEM_MOOSE = "A perfectly normal cursed moose thing.",

        MERMHAT = "Finally, I can show my face in public.",
        MERMTHRONE =
        {
            GENERIC = "Looks fit for a swamp king!",
            BURNT = "There was something fishy about that throne anyway.",
        },        
        MERMTHRONE_CONSTRUCTION =
        {
            GENERIC = "Just what is she planning?",
            BURNT = "I suppose we'll never know what it was for now.",
        },        
        MERMHOUSE_CRAFTED = 
        {
            GENERIC = "It's actually kind of cute.",
            BURNT = "Ugh, the smell!",
        },

        MERMWATCHTOWER_REGULAR = "They seem happy to have found a king.",
        MERMWATCHTOWER_NOKING = "A royal guard with no Royal to guard.",
        MERMKING = "Your Majesty!",
        MERMGUARD = "I feel very guarded around these guys...",
        MERM_PRINCE = "They operate on a first-come, first-sovereigned basis.",

    },

    DESCRIBE_GENERIC = "It's a... thing.",
    DESCRIBE_TOODARK = "It's too dark to see!",
    DESCRIBE_SMOLDERING = "That thing is about to catch fire.",
    EAT_FOOD =
    {
        TALLBIRDEGG_CRACKED = "Mmm. Beaky.",
    },
}
