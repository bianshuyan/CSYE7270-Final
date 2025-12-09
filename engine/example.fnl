(local Novel (require :Novel))
(local {: SCENE : TEXT : TRANSITION : BRANCH : CHOICE : ASSIGN : GOTO : LABEL : HACK} Novel)
(local Transitions (require :Transitions))
(local script0
[
(SCENE "assets/butterfly.png")
(TEXT "This is a math class.")
(TEXT "As is known, math is the art of giving the same name to different things.")
(TEXT "What is a Boolean algebraic structure?")
(BRANCH
  "Choose the right answer."
  (CHOICE "A. a set of true and false"
          (GOTO "WRONG"))
  (CHOICE "B. an idempotent ring with unit"
          (GOTO "RIGHT")))
(LABEL "RIGHT")
(TRANSITION "assets/1.jpg" (Transitions.fadeOutIn 3))
(TEXT "Yeah, your're right.")
(GOTO "END")
(LABEL "WRONG")
(TRANSITION "assets/0.jpg" (Transitions.fadeOutIn 3))
(TEXT "Ah, you may think it twice before you answer it.")
(LABEL "END")
(TEXT "The class is over.")
])
(local story
  (Novel.new "example" 0 0 800 600 script0))
story