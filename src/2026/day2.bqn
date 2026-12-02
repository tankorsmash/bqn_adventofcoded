data ← •file.Lines "../../samples/2026/day2.txt"
# data ↩ •file.Lines "../../samples/2026/day2_alt.txt"
data ↩ •file.Lines "../../inputs/2026/day2.txt"

# dyadic show but returns paired args
DShow ← {•Show 𝕨‿𝕩⋄ 𝕩}

Log ← {msg𝕊val:
	•Show msg⋈val
	val
}
RLog ← {msg𝕊val:
	•Show (msg)⋈val
	val
}

leg ← "roygbv"
start ← 'v'
PartOne ← {𝕊lines:
	"leg"Log >⍉(↕∘≠)⊸(⋈¨)leg
	d← leg⊐∾lines

	"leg"Log ⋈leg
	Iter ← {next𝕊acc:
	  •Out ""
		"acc"Log (>·⊏⟜leg 6⊸|)⊸∾ 6|acc
		"next"Log (>·⊏⟜leg 6⊸|)⊸∾next
		"pre"Log steps← (6|acc) -˜ next
		"acc"Log acc + "steps"Log {steps≤0 ? steps+6; steps}
	}
	0 Iter´ ⌽d
}

PartTwo ← {𝕊lines:
	∞
}

SolutionValidator ← {part‿expected𝕊answer:
	max_length ← expected ⌈○(≠•Fmt)  answer
	err_msg ← ("
Part "∾(•Fmt part)∾" is wrong!"∾"
Expected: "∾({»⍟(max_length⊸-≠𝕩) max_length⊸↑𝕩} •Fmt expected)∾"
  Actual: "∾({»⍟(max_length⊸-≠𝕩) max_length⊸↑𝕩} •Fmt answer))∾"
"
	err_msg!(expected= answer)
	•Show "Correctly solved Part "∾(•Fmt part)∾": "∾(•Fmt answer)
}

AtLeastPartialSolutionValidator ← {part‿expected𝕊answer:
	err_msg ← ("Part "∾(•Fmt part)∾" is too low! Got instead: "∾(•Fmt answer))
	err_msg!(expected≥ answer)
	•Show "Correctly solved Part "∾(•Fmt part)∾": "∾(•Fmt answer)
}

AtMostPartialSolutionValidator ← {part‿expected𝕊answer:
	err_msg ← ("Part "∾(•Fmt part)∾" is too high! Got instead: "∾(•Fmt answer))
	err_msg!(expected< answer)
	•Show "Correctly solved Part "∾(•Fmt part)∾": "∾(•Fmt answer)
}


"part 1: " Log PartOne data
# "part 2: " Log PartTwo data

# sample
# 1‿30 SolutionValidator PartOne data
# input
# 1‿??? SolutionValidator PartOne data

# sample
# 2‿??? SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
