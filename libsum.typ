#let _title-case(string) = {
  return string.replace(
    regex("[A-Za-z]+('[A-Za-z]+)?"),
    word => upper(word.text.first()) + word.text.slice(1),
  )
}

#let _definition-color = blue.darken(50%)

#let titlepage(university, course-code, course-name, type: "Lecture Notes") = [
  #align(right, [
    #text(university)
  ])
  #v(1fr)
  #line(length: 100%)
  #align(center, [
    #text(course-code, size: 16pt)

    #text(course-name, size: 24pt, weight: "bold")

    #text(type, size: 16pt)
  ])
  #line(length: 100%)
  #v(1fr)
  #text(datetime.today().display())
  #pagebreak()
]

#let definitions-state = state("definitions", ())

#let define(name, meaning) = {
  definitions-state.update(defs => {
    defs.push((name: _title-case(name), meaning: meaning))
    defs
  })

  text(name, weight: "bold", fill: _definition-color)
}

#let glossary() = context {
  heading("Glossary")
  let defs = definitions-state.get()

  for def in defs {
    grid(
      columns: (20%, 80%),
      column-gutter: 1em,
      row-gutter: 0.6em,
      text(def.name, weight: "bold", fill: _definition-color),
      def.meaning,
    )
    v(0.2em)
  }
}
