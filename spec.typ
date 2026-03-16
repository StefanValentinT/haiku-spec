#import "spec_format.typ": *
#show: project

#section[Introduction][
  #rule[This document specifies the Haiku Programming Language.]

  #rule[Numbered text in this specification is authoritative unless explicitly stated otherwise.]
  #rule[Sentences displayed in italics are non-authoritative unless otherwise noted and are intended solely to provide explanatory or descriptive information.]
  #rule[Examples are non-authoritative and are provided for illustrative purposes only.]

  #info[This sentence is highly informative in its nature.]

  #exam[This is an example of an example.]

  #rule[All appendices in this document are informative and are not part of the normative specification.]

  #rule[Within this specification, certain keywords are used to indicate the requirements placed upon conforming implementations.]

  #rule[*"Shall"* or *"Must"* denotes a mandatory requirement. A conforming implementation must satisfy all requirements expressed with this term.]

  #rule[*"Shall not"* or *"Must not"* or *"May Not"* denotes a prohibition. Behaviour described using this term is forbidden for conforming implementations.]

  #rule[*"May"* denotes permission. Implementations are allowed, but not required, to perform the behaviour or allow the programmes described.]

  #rule(id: "not_all")[A conforming implementation may implement all behaviour defined by the authoritative text of this specification. However, it shall not implement any behaviour that would lead to the acceptance of otherwise incorrect programmes according to this specification. Therefore, a conforming implementation must reject all incorrect programmes and may accept some correct programmes.]

  #info[#rref("not_all") is intended to make it easier to implement compilers, while at the same time providing the guarantee that a correct compiler will never silently execute incorrect code. An official compiler that fully implements this specification is also available, and its use is recommended in practice.]

  #rule[A conforming implementation may provide additional tools, libraries, or extensions, provided that they do not modify the behaviour defined by this specification.]
]