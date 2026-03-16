#let PAGE_MARGIN = 2.5cm
#let FONT = "New Computer Modern"
#let MONO_FONT = "New Computer Modern Mono"
#let LABEL_SPACE = 1.5em
#let PAR_SPACE = 0.75em
#let CHAPTER_SIZE = 24pt

#let ch_counter = counter("chapter")
#let depth = state("depth", 0)
#let rule_refs = state("rule_refs", (:))

#let lvl(i) = counter("lvl-" + str(i))

#let project(body) = {
  set page(
    paper: "a4",
    margin: PAGE_MARGIN,
    background: rotate(-45deg,
      text(100pt, fill: luma(92%), weight: "bold", font: MONO_FONT)[DRAFT]
    ),
    numbering: "1",
  )
  set text(font: FONT, size: 11pt, lang: "en")
  show raw: set text(font: MONO_FONT, size: 9pt)
  show heading: none
  set par(justify: true, spacing: PAR_SPACE, first-line-indent: 0pt)
  pagebreak(weak: true)
  align(center, block(below: 20pt)[
    #text(size: CHAPTER_SIZE)[Contents]
  ])
  outline(title: none, indent: 2em)
  body
}

#let item_layout(lbl, body) = {
  v(PAR_SPACE)
  grid(
    columns: (auto, 1fr),
    gutter: 0pt,
    align(right, lbl),
    body
  )
}

#let get_num(d) = {
  let num = str(ch_counter.get().first())
  for i in range(0, d) {
    num += "." + str(lvl(i).get().first()+1)
  }
  num
}

#let get_label() = context { [#get_num(depth.get())] }

#let section(title, body) = {
  context {
    let d = depth.get()
    if d == 0 {
      ch_counter.step()
      for i in range(0, 10) { lvl(i).update(0) }
    } else {
      for i in range(d, d + 10) { lvl(i).update(0) }
    }
  }

  context {
    let d = depth.get()
    heading(level: d + 1, title, outlined: true)
  }

  context {
    let d = depth.get()
    if d == 0 {
      pagebreak(weak: true)
      align(center, block(below: 20pt)[
        #text(size: CHAPTER_SIZE)[
          #ch_counter.display() #h(PAR_SPACE) #title
        ]
      ])
    } else {
      v(1.5em)
      align(center, block(below: 20pt)[
        #text(size: CHAPTER_SIZE)[
          #get_label() #h(LABEL_SPACE) #title
        ]
      ])
      v(1em)
    }
  }

  depth.update(d => d + 1)
  body
  depth.update(d => d - 1)
}

#let rule(body, id: none) = context {
  let d = depth.get()
  if d > 0 {
    lvl(d - 1).step()
    for i in range(d, d + 10) { lvl(i).update(0) }
  }
  let num = get_num(d)
  if id != none {
    rule_refs.update(r => { r.insert(id, num); r })
  }
  item_layout([#num #h(LABEL_SPACE)], body)
}

#let rref(id) = context {
  let refs = rule_refs.final()
  if id in refs { [Rule #refs.at(id)] } else { [Rule ???] }
}

#let info(body) = item_layout([], [_ #body _])
#let exam(body) = item_layout([], [#underline[Example] #h(LABEL_SPACE) _ #body _])