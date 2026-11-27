Hi! This is a small fork of the incredible work already done on Slot. I wanted some features for my kids to use in their upcoming Christmas presents. Words written by me, a human person, code written by claude, same as Slot.

If you don't need these features, use OG Slot or another fork:
-Custom shutdown message(s)
-Multiple startup images, which are randomly selected from
-Pokemon game trade connection

### Pokemans
gpSP only allows games with identical checksums and a bunch of other stuff to link. This is obviously an issue for Pokemon games, where you usually want to trade between them. In my case, one of my kids gets Recharged Yellow by Jaizu, one gets Leaf Green, and one gets Fire Red.

Claude was able to figure this out and rebuild the trade system while adding a grouping feature for the games in this generation: Ruby, Sapphire, Emerald, FireRed, LeafGreen and ROM hacks based on them. Note that romhacks may not work, but anything close to vanilla in this area should. I've tested with fire red to green and fire red to yellow, and both worked no problem. Note that before linking you'll need to hit 'start' when the game is selected and switch over to gbSP, the other emulation option.

I haven't explored linking with gameboy color games or anything like that, and I'm guessing it does not work.

Connections also work in kid mode.

### Boot Images
Put your images in Config/bootlogos. They need to be a 24bit bitmap that matches the aspect ratio, 720x420. An image will be selected at random on shutdown and displayed at the next boot.

I used this to add 50 pictures of our cats. It's fun.

### Shutdown Messages
Add shutdown_message=your message here to baseos.conf. If there aren't any it will default to "Powering Down". The longest message that fits on the screen is "The mitochondria is the powerhouse of the cell". Unlike the boot images, which are random, these display in a loop, so you could leave a series of connected messages if you wanted.

I used this to add a series of inside jokes, reminders to hug mom and dad, etc into the shutdown sequence.

### Updates
Installing this fork means you'll get pull updates from this fork, which likely won't happen. It looks like Slot is pretty close to being final, so it might not matter to you, but I doubt I'll be pulling any new builds into this one down the road. I've completed the job I wanted to do for my kids' Christmas presents, and I'm really happy with how it turned out.

Everything below is from slot's original README.

---

# What is slot?

A bespoke, Game Boy-centric frontend for the Anbernic RG SP.

Has support for GBA, GBC, and GB titles only.

---

# What does it look like?

<p align="center">
<img src=".github/resources/screenshots/carousel.gif" width="48%" alt="Scrolling the cart carousel across the Game Boy Advance, Game Boy and Game Boy Color shelves">
<img src=".github/resources/screenshots/core-picker.gif" width="48%" alt="Flipping a cart to its circuit board to choose mGBA or gpSP">
</p>

<p align="center">
<img src=".github/resources/screenshots/link.gif" width="96.5%" alt="Two SPs racing in Mario Kart over the emulated link">
</p>

---

# Supported Devices

| Device                | Since Version |
|-----------------------|---------------|
| Anbernic RG SP        | Always        |
| Anbernic RG 34XX      | 1.4.0         |
| Anbernic RG 34XXSP    | 1.4.0         |

## Devices I never wanted to support that slot works on

| Device                | Since Version |
|-----------------------|---------------|
| Anbernic RG 35XXSP    | 1.5.0         |
| Anbernic RG 35XX Plus | 1.5.0         |
| Anbernic RG 35XX-H    | 1.7.0         |
| Anbernic RG 35XX Pro  | 1.15.0        |
| Anbernic RG 28XX      | 1.6.0         |

---

# AI Disclosure

The Rust frontend, and the SVGs on [slot-cfw.fyi](https://slot-cfw.fyi), were put together by Claude.
I reviewed everything that was produced. All documentation is 100% free-range, meatbag prose.

My goal with this project was to recreate the feeling of playing my GBA SP in the back seat as a kid,
but with a few modern creature comforts.

Nothing about this project is exciting or groundbreaking from a technological perspective, and as a
result, I delegated the glue code. mGBA, gpSP and Gambatte have been around forever and are the true stars of
this show. The incredible skeuomorphic art is the work of [Markus](https://github.com/MarkusMaribu), an
artist who saw the bare-bones version and offered to dress it up.

I understand if my use of AI is a dealbreaker for you. Just know it's the least interesting part of
what's here.

Figured I should share the end result of all the wasted water. ✌🏻

---

# Spread Joy!

I've spent a lot of time building slot.

If you enjoy using it and feel inclined to pay it forward, go do something nice for someone! ❤️
