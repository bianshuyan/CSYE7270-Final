# CSYE7270-Final

## Code Description

- match: a pattern matching macro
- env0, env1: environment implementations
- interp: the simplest interpreter
- let: let implementation (interpreter)
- lambda0: lambda implementation (interpreter)
- debruijn: de Bruijn indexing
- call-by-value: call-by-value impl (interpreter)
- call-by-reference: call-by-reference impl (interpreter)
- call-by-name: call-by-name impl (interpreter)
- call-by-need: call-by-need impl (interpreter)
- stream: stream processing
- cps: CPS transformation

## The Visual Novel Engine Description

1. SCENE(path)

Purpose: Change the current background image.
The engine loads the image at path and displays it as the scene.

2. ASSIGN(var, exp)

Purpose: Evaluate expression exp and store its value in the environment under var.
Used for variables, flags, counters, etc.

3. LABEL(label)

Purpose: Mark a position in the script with a name (like a jump target).
goto can jump back to this point later.

4. GOTO(loc)

Purpose: Jump execution to a label.
loc is an expression that should evaluate to a label name.

5. BRANCH(prompt, CHOICE(...), CHOICE(...), ...)

Purpose: Present the player with a list of choices.
The prompt is the question or dialogue to show below the buttons.
Execution stops until the player chooses one option.

6. CHOICE(text, effect1, effect2, ...)

Purpose: Define a single selectable option inside a branch.

text is what appears on the button.

effects run immediately when the choice is selected (assignments, gotos, etc.).

7. TEXT(text)

Purpose: Display dialogue or narration inside the textbox.
Execution pauses until the next click.

8. COND(cond, effect1, effect2, ...)

Purpose: Check condition cond.
If true, run all effects.
Execution always continues past this statement.

9. TRANSITION(path, make)

Purpose: Start a visual transition to another scene.

Loads new scene image at path.

make(self) must return a transition object with update/draw/finished.

Execution pauses until the transition finishes.

10. HACK(func)

Purpose: Run a custom Lua function func(self) directly.
A low-level escape hatch for advanced behavior.

## Presentation Link

https://drive.google.com/drive/folders/1us2D337hzc0wNjnmiITWmmkrZrFXtyv3?usp=sharing

## Reference

- Essentials of Programming Languages
- Programming Languages: Application and Interpretation
- Lisp in Small Pieces
- Structure and Interpretation of Computer Programs
- Types and Programming Languages
- Semantics Engineering with PLT Redex
- Practical Foundations for Programming Languages
- Software Foundations
- The Little Schemer
- The Seasoned Schemer
- Scheme and the Art of Programming
- ML for the Working Programmer
- CONS Should Not Evaluate its Arguments
