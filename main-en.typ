// MIT No Attribution
// 
// Copyright (c) 2025 Gabriel Moreira
// 
// Permission is hereby granted, free of charge, to any person obtaining a copy of this
// software and associated documentation files (the "Software"), to deal in the Software
// without restriction, including without limitation the rights to use, copy, modify,
// merge, publish, distribute, sublicense, and/or sell copies of the Software, and to
// permit persons to whom the Software is furnished to do so.
// 
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
// INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
// PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
// HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
// OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
// SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
// ---
// Content under CC-BY 4.0
// ---
// (Feel free to use)

#pdf.attach("main-en.typ")

#import "@preview/touying:0.6.1" as tou: *
#import "@preview/cetz:0.4.2"
#import "@preview/fletcher:0.5.8"
#import "@preview/pinit:0.2.2"
#import themes.metropolis: *

#set text(lang: "en")
#show raw: set text(font: "Fira Mono", 1.0em)
#set raw(syntaxes: "assets/gleam.sublime-syntax")

#let typst-logo(height: 1em) = box(image("/assets/typst-logo.png", height: height), height: height, radius: height * ((20pt + 0em)/(0pt + 3em.to-absolute())), clip: true)

#show link: set text(blue)


#let handout = false // to disable pauses
#show: metropolis-theme.with(
  // aspect-ratio: "16-9",
  footer: self => self.info.institution,
  config-info(
    title: v(-4em) + [Thoughts on Gleam Script],
    subtitle: text(0.9em)[An exploration on a feature idea\ _A Gleam Gathering 2026 lightning talk_] + v(-3em),
    // subtitle: text(0.9em)[Ferramenta de linguagens de programação para a orquestração de APIs com descrições semânticas de conexões e relações],
    author: [Gabriel Moreira \<#link("mailto:hello.pgbiel@outlook.com")\>\
  GitHub: #link("https://github.com/PgBiel")[\@PgBiel]],
    date: datetime(year: 2026, month: 2, day: 21),
  ),
  config-colors(
    primary: eastern.darken(10%),
    secondary: eastern.darken(30%),
    neutral-lightest: eastern.lighten(80%),
  ),
  config-colors(
    primary: purple.darken(-20%),
    secondary: purple.darken(40%),
    neutral-lightest: purple.lighten(80%),
    neutral-dark: purple.darken(40%),
  ),

  config-common(
    handout: handout
  )
)

#set text(32pt)
#set text(font: "Fira Sans")

#let farrow = fletcher.edge.with("-|>")
#let fill-rest = block.with(height: 1fr, width: 100%)

#let alternatives-fn(fn, count: 0) = alternatives(..range(count).map(i => fn(i+1)))

#title-slide()


#show raw.where(block: true): it => {
  
    show strong: it => text(weight: "bold", it.body)
    it
}
#let quick-example(example-code, n, override-output: none, style-input: it => it, style-output: it => it) = grid(
  columns: (1fr, 1fr),
  column-gutter: 0.5em,
  [
    #set text(31pt)
    #show: block.with(fill: luma(200), radius: 10pt, inset: 20pt, width: 100%, height: 100%)
    #show: style-input

    // Fix slide overriding strong color
    #show strong: it => text(weight: "bold", it.body)
    #example-code
  ], (if n <= 1 { hide } else { x => x })({
    show heading: it => it.body
    set heading(numbering: _ => [1.])
    set text(30pt)
    // Fix slide overriding strong color
    show strong: it => text(weight: "bold", it.body)
    show: block.with(fill: luma(255), radius: 10pt, inset: 20pt, width: 100%, height: 100%)

    show: style-output
    // Evil bit hack: avoid interference between the heading here and our slide's heading by replacing it and its reference with text.
    let sanitized-input = example-code.text.replace("= Introduction", "#block(text(1.4em, weight: \"bold\")[Introduction])").replace("@sec", "Section 1").replace("<sec>", "")
    eval(
      if override-output != none { override-output } else { sanitized-input },
      mode: "markup"
    )
  })
)

= Motivation

== Problem

- Single-file programs

  - Embed in projects

== Use cases

- Scripts
  - Commands
  - I/O
    - Piping

#pagebreak()

- Glistix (https://github.com/glistix/glistix)
  - Build scripts

== Why Gleam?

- Syntax
- Packages
- Community #emoji.heart.purple

= Solution

== Existing Solutions

- `flicker`
  - Bash script by rebecca
  - Temporary directory

== Proposed Solution

- In-compiler (or extension)
  - `gleam run file.gleam` #pause

- Reduced I/O

  - Reuse source & config
  
  - Only cache build artifacts

== Proposed Solution

- Pre-available dependencies
  - Standard library
  - I/O
  - Command invocation #pause

- Top-level comment config
  - Config
  - Externals

== Basic Syntax

```gleam
// [dependencies]
// simplifile = ">= 2.0.0"
import simplifile

// ...
fn main() {
  stdin()
  |> simplifile.write(to: "abc.txt")
}
```

== Pre-available dependencies

```gleam
fn main() {
  io.println("Working...")
}
```

== Externals

````gleam
// ```js
// function print(text) {
//   console.log(text)
// }
// ```

@external(javascript, "script", "print")
fn print(text: String) -> Nil
````

#focus-slide[
  #v(-2em)
  Thank you!

  #import "@preview/tiaoma:0.3.0"
  #let pres-url = "https://github.com/PgBiel/gleam-script-pres"
  #tiaoma.qrcode("https://google.com")
  #scale(350%, block(fill: white, inset: 5pt, tiaoma.qrcode(pres-url, options: (option-1: 4))) + v(10pt, weak: true) + text(0.15em)[
    #show link: set text(white)
    Made with Typst\ 
    #link(pres-url)
  ])
]