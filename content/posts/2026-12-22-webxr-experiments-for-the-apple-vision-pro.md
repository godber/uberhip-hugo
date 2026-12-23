---
title: "WebXR experiments for the Apple Vision Pro"
date: 2026-12-22T19:16:52-07:00
draft: false
---

I am still a metaverse nerd. I still spend time thinking about how to interpret
complex systems in a 3D immerisve way.  To that end, I have recently been
working on implementing a series of [WebXR](https://immersiveweb.dev/)
examples for the Apple Vision Pro (AVP).  This post introduces my recent
experiments which are pretty basic but build into increasingly complex demos.
There's a lot of similarity if not exact duplicates from the
[WebXR Samples](https://immersive-web.github.io/webxr-samples/) page.

If you just want to jump to the site with the demos here you go: <https://hawt.site/godber/avp/>

> [!WARNING] LLM Usage Notice
> The text of this blog post was written by me, the code and demos were built
> with help from LLM coding agents.

A brief aside on earlier projects in this space that I haven't posted about yet.
One was to visualize the RGB color space of an image.  I called this a Tristogram and an early
prototype can be seen here <https://misc.uberhip.com/tristogram/>.  Another
recent attempt was trying to visualize our complex network of [Teraslice](https://github.com/terascope/teraslice)
jobs in 3d, that is still occasionally useful and I have been making gradual
improvements: <https://github.com/godber/teraslice-3d>.

## Why WebXR on the Apple Vision Pro

Why WebXR on the AVP?  The free and open web is human kind's greatest communication tool, so it's a
great place to start.  I am also a "the web/internet IS the metaverse" kind of person.  Additionally
the barrier to entry for webdev is so much lower than native VisionOS development and fighting App
Store or TestFlight barriers are a waste of time for simply playing with these things.  Enough
rambling lets see the demos!

## The Experiments

### Hand Tracking in a three.js scene

I was happy to see that hand tracking and multiple representations of the users
tracked hands were readily available in a three.js scene like this.  This page
includes "gaze and pinch" mechanics to interact with the objects and the hand
model mode:

https://hawt.site/godber/avp/demos/04-threejs-scene.html

![Hand tracking demo with two gray mesh hands reaching toward floating shapes and a hand display panel](/images/avp-hand-tracking-shapes.png)

### Spatial Audio

I was delightfully surprized by the Spatial Audio demo.  I wasn't even aware
there was a Web API for this ... I thought this demo did a great job of
demonstrating the spatial aspect of the audio, it has a bee flying around the
users head and you can use the "gaze and pinch" selection mechanism to toggle
the sounds.  Check out the [Mozilla Docs on Spatial Audio](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API/Web_audio_spatialization_basics), it is based on a `PannerNode`
and a `pannerModel`.

Here's the link to "my" demo:

https://hawt.site/godber/avp/demos/07-spatial-audio.html

This has me thinking, if you are a human who literally wrote the example above,
or any of the simpler examples on the page, thanks for your hard work.  The
example above was just a one shot implementation from the LLM agent I was using
and includes no real "molding" by iterative prompting on my part.  The simple
examples all mostly fall into this category.

![Spatial audio scene with bird, bee, drone, clock and bell sound sources around a listener](/images/avp-spatial-audio.png)

### Mars Panorama

This demo is what motivated me to actually pick up this WebXR on AVP work.  At
one time I was heavily involved in NASA Mars Rover projects and I had come
across the ASU webpage for the Mastcam-Z.  The Mastcam-Z instrument is a project
I worked on the early stage of when I was still at ASU and has a [great
international team](https://mastcamz.asu.edu/team/).

https://mastcamz.asu.edu/galleries/sol-1968-mastcam-z-360-panorama-56-marble-mountain-idubi-and-badger-peak/
https://mastcamz.asu.edu/mars-images/panoramas-mosaics/
https://mastcamz.asu.edu/mastcam-zs-360-panorama-collection/

https://hawt.site/godber/avp/demos/11-mars-panorama.html

![Mars panorama with a rover's arm in the foreground](/images/avp-mars-rover-panorama.png)

### Joy-Con as a Gamepad

![3D model of a blue Joy-Con waiting for a gamepad to pair](/images/avp-joycon-gamepad.png)

### Moving Around: Teleport, Drag and Stick

![Maze demonstrating teleport, drag and stick movement](/images/avp-locomotion-maze.png)

### Smashing Blocks

![Kitten photo behind a wall of colored blocks](/images/avp-kitten-block-wall.png)

### Putting It Together: Free the Kitten!

![Free the Kitten game: a maze navigated with a Joy-Con](/images/avp-free-the-kitten-maze.png)

## What Worked

## What Didn't

## What's Next
