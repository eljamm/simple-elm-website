# Description

I chose to follow [Learn you an Elm](https://learnyouanelm.github.io/) as a starting point. Turns out that's too out of date and I literally had issues running the first code example. So I switched to the [official Elm guide](https://guide.elm-lang.org/).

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

---

> there are some things you can only get from a functional language like Elm

According to this, functional programming helps us avoid runtime errors and offers friendly error messages. How is that so?

From what I understand, this is in comparison to the JS, which indeed doesn't have a type system, and thus the lack of build-time checks.

It also says that it helps make reliable refactoring, which from my Nix experience is something I fully agree with.

# 02 - Core Language

- values: simple building blocks, often times primitives like strings and integers
- functions: a way to transform values (inputs -> function -> output)

## Lists

> names =
> [ "Alice", "Bob", "Chuck" ]

We can do:

```elm
> names =
    [ "Alice", "Bob", "Chuck" ]

> List.isEmpty names
False

> List.length names
3

> List.reverse names

> numbers =
    [4,3,2,1]

> List.sort numbers

> increment n =
    n + 1

> List.map increment numbers
[5,4,3,2]
```

I can see now how nice having a type-system in a functional language can be ^-^

Also, Everything is neatly tucked into a namespace, as opposed to having everything in `lib`.

**PS:** all elements of a list must have the same type.

## Tuples

Unlike lists, tuples values don't have to be the same type.

```elm
isGoodName name =
  if String.length name <= 20 then
    (True, "name accepted!", "hi", "wow")
  else
    (False, "name is too long", "no", "wait")
```

Q: do tuples only return 2-3 elements?

A: yup, else:

```
-- BAD TUPLE ------------------------------------------------------------- /repl

I only accept tuples with two or three items. This has too many:

2| isGoodName name = (True, "name accepted", "hi", "wow!")
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
I recommend switching to records. Each item will be named, and you can use the
`point.x` syntax to access them.

Note: Read <https://elm-lang.org/0.19.1/tuples> for more comprehensive advice on
working with large chunks of data in Elm.
```

## Records

This data structure:

- can hold many values
- associates eacho value with a name

```elm
> john =
  { first = "John"
  , last = "Hobson"
  , age = 81
  }

> john.last
"Hobson"
```

Drawing parallels with Nix, records look like attribute sets.

Unlike Nix, though, we can access "fields" through "access functions":

```elm
> .last john
"Hobson"

> List.map .last [john,john,john]
["Hobson","Hobson","Hobson"]
```

Updating values is a bit different, though:

```elm
> { john | last = "Adams" }
{ first = "John" , last = "Adams" , age = 81 }
```

An important thing to note here is that we're actually creating a new record when we're updating values (we don't have state, ergo functional programming).

The guide says that this is efficient because Elm shares values between records as much as it can.

# 03 - The Elm Architecture

We can break an Elm program into 3 parts:

- Model: application state
- View: state -> HTML
- Update: messages -> update state

See the [button example](./main.elm) for how all of this fits together.

**PS:** the code uses: type annotations, type aliases, and custom types.

## Main

## Model

## View

## Update

# Resources

- [Learn You an Elm](https://learnyouanelm.github.io/)
- [sporto/awesome-elm: curated list of useful Elm tutorials, libraries and software](https://github.com/sporto/awesome-elm?tab=readme-ov-file#learning-guides)
