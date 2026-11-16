extends Node

var intro_dialogue = [
	"{Living as a witch in a village stuck in the past is no easy feat... But you manage.}",
	"{That is, until, one day, somebody snitches on you.}",
	"{Your only goal now is to find them, and curse them before they can continue to spread rumors.}",
	"{So the other villagers won’t burn you at the stake.}",
	"I need to find a way to make the snitch shut up.",
]

var smith = [
	"Oi, what’s up? I don’t have much time right now, Patty wants me to put on some cat tree or other... Have you come to buy lumber?",
	"No? Well, shame. I’ve been stocking up recently, what with this dry season. Perfect weather for choppin’ and hanging around with friends!",
	"Oh, speaking of which—I was at Mr. Sawyer’s place earlier. Interesting knowledge that guy has...",
	"[He looks at you a bit weird.]",
	"...But I’m sure he’s wrong about most of what he thinks. Well, he’s a nice guy either way... He made me this earlier. Isn’t it beautiful?",
	"[He hands you a little metal a heart, a warm grin on his face, supposedly at the thought of the blacksmith from earlier.]",
	"[His fond expression is interrupted by Patty yelling his name from a few houses over.]",
	"Oh, well, I’ve gotta go. As mentioned, cat tree. Bye now!",
	"[He rushes off to his wife before you can give him back the little heart.]",
	"{{You got metal heart!}}"
]

var patty = [
	"[You enter the church. You spot Patty, who looks momentarily caught off-guard, but she quickly recovers.]",
	"Oh, hello, dear! I was just about to leave church. It’s Sunday, after all.",
	"Ahh, it is nice with some sun every once in a while! You’d think somebody had cast a curse with all the storms we’ve been having recently...",
	"Suppose you don’t know anything about that? No? Well... It’s no matter, anyways.",
	"[She fidgets nervously with a loose string on her sweater.]",
	"Ahem...Either way! I was talking to Mr. Sawyer the other day, about— err... Well, actually, it doesn’t matter what it’s about. Well, I got home just in time to finish knitting my new sweater. It’s got cats on it!",
	"[She excitedly gestures towards herself, pointing at each cat one by one.]",
	"See, there’s Whiskers, and Pumpkin, and that’s Walnut, and there’s Fluffy! Ohh, I love my cats so dearly. How ironic that this shirt already has cat hairs all over it.",
	"Oh, well... Did you need anything?",
	"[You shake your head.]",
	"Well, I have business to attend to, then! My husband and I are putting together a new cat tree today. Oh, and if you happen to see her, tell Regina I said hello!",
	"[Patty goes back into the boutique, leaving behind only a few cat hairs on the ground.]",
	"{{You gained cat hair!}}"
]

var regina = [
	"Ahhh, it’s you! Think of the devil, I suppose.",
	"What are you doing here? You want to hear about the recent gossip?",
	"Well... A little birdie told me there’s a witch amongst us here. Spooky stuff, I know. Although, personally, it makes sense to me that a man started this rumor. Only men would be frightened by a woman in control. Ha!",
	"[She laughs, a rich-sounding pearly one.]",
	"Well, you didn’t hear it from me. Take care.",
	"[She turns to leave. After the door closes, you notice a pearl earring on the ground. She must’ve dropped it.]",
	"{{You got pearl!}}"
]

var sawyer = [
	"[Upon seeing you, his eyes go a little wide for a split second.]",
	"Oh—! Why, hello there, fellow villager...!",
	"[He clears his throat.]",
	"Uhh... What brings you here? I reckon you’re not interested in a freshly smithed horseshoe? Y’know, for, err, luck. Or to ward off any sort of evil... spirits... or witches...",
	"[You sent him a weirded-out look.]",
	"Or perhaps a heart! A little metal heart! Quite finicky, those are! I made one for Mr. Smith just yesterday, invited him over for a chat and gave it to him. Oh, his face lit up like a kid on Christmas morning, I tell ya!",
	"Not that there was anything particularly special about it. Oh, well, he gave me one of his flannels in return.",
	"Well, gave and gave... He forgot it here. Though, when I went to pick it up, I noticed a flayed piece on the table. Maybe you can use it for something? The flannel, though, I’m keeping to myself. Another excuse to invite over Mr. Smith.",
	"[He smiled at the presumed thought of Mr. Smith.]",
	"Oh, well, enough of my ramblings! See you, witch......",
	"[Panic flashed across his face.]",
	"............",
	"......whichever time we’ll meet again!",
	"[He slams the door before you get to say goodbye.]",
	"{{You got flannel piece!}}"
]

var dialogue_map = {
	"smith": smith,
	"patty": patty,
	"regina": regina,
	"sawyer": sawyer
}
