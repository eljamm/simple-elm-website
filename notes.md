# Description

I chose to follow [Learn you an Elm](https://learnyouanelm.github.io/) as a starting point

These are my notes that I took as I read the tutorial.

# 01 - Introduction

> What's Elm?

- functional programming language
- functions are stateless

Just like Nix, in Elm we declare what things are, rather than tell the computer what to do. And also, everything is expressed through functions.

This programming paradigm gives us reproducibility, meaning that the same inputs always produce the same outputs.

> Elm is eager, unlike Haskell, which is lazy. That means, in Elm, if you call a function, the arguments are fully evaluated before they are passed to the function.

That's interesting, I wonder why this is the case. Nix is lazy, which means you'd only evaluate the things you need.

> Elm is statically typed.

Does eager evaluation go better with statically-typed languages?

> Elm uses a very good type system that has type inference.

We don't have to add types when the type-system can guess this, which is a huge boost for development.

# Resources

- [Learn You an Elm](https://learnyouanelm.github.io/)
- [sporto/awesome-elm: curated list of useful Elm tutorials, libraries and software](https://github.com/sporto/awesome-elm?tab=readme-ov-file#learning-guides)
