---
title: "WebXR experiments for the Apple Vision Pro"
date: 2026-12-22T19:16:52-07:00
draft: false
---

I am still a metaverse nerd. I still spend time thinking about how to interpret
complex systems in a 3D immersive way.  To that end, I have recently been
working on implementing a series of [WebXR](https://immersiveweb.dev/)
examples for the Apple Vision Pro (AVP).  This post introduces these
experiments which are pretty basic but build into increasingly complex demos.
There's a lot of similarity if not exact duplicates from the
[WebXR Samples](https://immersive-web.github.io/webxr-samples/) page.

If you just want to jump to the site with the demos, here you go: <https://hawt.site/godber/avp/>.
Each demo page includes some description, but those are 100% LLM generated.

> [!WARNING] LLM Usage Notice
> The text of this blog post was written by me, the code and demos were built
> with help from LLM coding agents.  I did add spelling and light grammar fixes
> via LLM on [commit `6c527da`](https://github.com/godber/uberhip-hugo/commit/6c527da2b058e9a312b256383459485888956533).

A brief aside on earlier projects in this space that I haven't posted about yet.
One was to visualize the RGB color space of an image.  I called this a Tristogram and an early
prototype can be seen here <https://misc.uberhip.com/tristogram/>.  Another
recent attempt was trying to visualize our complex network of [Teraslice](https://github.com/terascope/teraslice)
jobs in 3D, which is still occasionally useful, and I have been making gradual
improvements: <https://github.com/godber/teraslice-3d>.

## Why WebXR on the Apple Vision Pro

The free and open web is humankind's greatest communication tool, so it's a
great place to start. I am also a "the web/internet IS the metaverse" kind of
person. Additionally, the barrier to entry for webdev is so much lower than
native visionOS development and fighting App Store or TestFlight barriers is a
waste of time for simply playing with these things. Enough rambling, let's see the
demos!

## The Experiments

### Hand Tracking in a three.js scene

I was happy to see that hand tracking and multiple representations of the user's
tracked hands were readily available in a three.js scene like this.  This page
includes "gaze and pinch" mechanics to interact with the objects and the hand
model mode:

https://hawt.site/godber/avp/demos/04-threejs-scene.html

![Hand tracking demo with two gray mesh hands reaching toward floating shapes and a hand display panel](/images/avp-hand-tracking-shapes.png)

### Spatial Audio

I was delightfully surprised by the Spatial Audio demo.  I wasn't even aware
there was a Web API for this ... I thought this demo did a great job of
demonstrating the spatial aspect of the audio. It has a bee flying around the
user's head and you can use the "gaze and pinch" selection mechanism to toggle
the sounds.  Check out the [Mozilla Docs on Spatial Audio](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API/Web_audio_spatialization_basics), it is based on a `PannerNode`
and a `pannerModel`.

Here's the link to "my" demo:

https://hawt.site/godber/avp/demos/07-spatial-audio.html

![Spatial audio scene with bird, bee, drone, clock and bell sound sources around a listener](/images/avp-spatial-audio.png)

This has me thinking, if you are a human who literally wrote the example above,
or any of the simpler examples on the page, thanks for your hard work.  The
example above was just a one-shot implementation from the LLM agent I was using
and includes no real "molding" by iterative prompting on my part.  The simple
examples all mostly fall into this category.

### Mars Panorama

![Mars panorama with a rover's arm in the foreground](/images/avp-mars-rover-panorama.png)

This demo is what motivated me to actually pick up this WebXR on AVP work.  I
was looking at [this blog post of a 360 Panorama taken by Mastcam-Z on Mars](https://mastcamz.asu.edu/galleries/sol-1968-mastcam-z-360-panorama-56-marble-mountain-idubi-and-badger-peak/).  It
linked to an interactive application that had VR capabilities, but it didn't
appear to support the AVP, so I thought I would see if I could make a simple
single-page 360 image for AVP.

[My demo](https://hawt.site/godber/avp/demos/11-mars-panorama.html) worked out
pretty well. I don't really see a difference between the 8k and 12k images and
the pinch to toggle the projection doesn't make much sense but it still looks
good.  The one rough spot is the pinch and drag to rotate is a little hard to
stomach, adding vignetting to that might make it more tolerable.

They have a lot more images that I might play with in the future:

* https://mastcamz.asu.edu/mars-images/panoramas-mosaics/
* https://mastcamz.asu.edu/mastcam-zs-360-panorama-collection/

### Free the Kitten!

![Kitten photo behind a wall of colored blocks](/images/avp-kitten-block-wall.png)

Demo: https://hawt.site/godber/avp/demo-games/01-free-the-kitten.html

After the first 9 demos, I had started understanding the interactions available
to me and thought "gaze and pinch" could be used to break blocks, so I came up
with the dumb "free the kitten" game. Now I just needed to come up with a way to
move around.

### Moving Around: Teleport, Drag and Stick

![Maze demonstrating teleport, drag and stick movement](/images/avp-locomotion-maze.png)

Demo: https://hawt.site/godber/avp/demos/10-locomotion.html

I tried a quick locomotion demo, taking the LLM's suggestions for interaction
models.  Teleport worked the best, but all of them felt limited, and left me
wanting a controller.

### Joy-Con as a Gamepad

![Blue Joy-Con model held in a tracked hand, with both hands drawn as white spheres at the joints](/images/avp-joycon-gamepad.png)

Demo: https://hawt.site/godber/avp/demos/13-joycon-in-hand.html

The limitations of the "gaze and pinch" made me want a physical controller.  I
wanted something simple and one handed.  Since a Nintendo Switch Joy-Con was
small and Bluetooth, it would connect to the Apple Vision Pro no problem.
Fortunately it also turned out to be presented to the browser as a Gamepad so I
could use the [Gamepad API](https://developer.mozilla.org/en-US/docs/Web/API/Gamepad_API).

I had to remap a few buttons to handle the vertical orientation and not all the
buttons worked but most did.  And most importantly the joystick worked, so I
had a way to control locomotion.

The other interesting thing here is that even though there is no location
information for the Joy-Con, I assume it is in the user's left hand. And
interestingly enough the LLM automatically added a way for the right hand to
adjust the orientation and location of that model relative to the left hand. I
thought that was a great idea, I would have just lived with the weird orientation
and moved on for this demo.

> [!NOTE] Accept Safari's Gamepad Permission Request
> It's easy to overlook the menubar-like approval for the website's access to
> the Joy-Con.  So if it's not working in VR, exit VR and make sure the Joy-Con
> is attached via Bluetooth and there is no "Accept" dialog bar on top of the
> page.

### Putting It Together: Free the Kitten!

![Free the Kitten game: a maze navigated with a Joy-Con](/images/avp-free-the-kitten-maze.png)

I made a quick locomotion demo using the Joy-Con, then decided to bring the
"Free the kitten" game into the locomotion demo:

https://hawt.site/godber/avp/demo-games/02-free-the-kitten-in-the-maze.html

That brought it all together and is where I thought I'd stop and write it up.
It's not amazing, but I brought together some interesting components, and I
would think one could build a real game with them.

## What's Next

Some ideas on where I might go with this in the future:

* Making a larger more maze-like board or adding more game-like features.
* There are Left AND Right camera mosaics on the Mastcam-Z webpage, would
displaying those give the user a sense of stereo depth?
* I'd love to add link traversal or portals within a space.
