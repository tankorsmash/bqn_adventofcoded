data ← •file.Lines "../../samples/2025/day3.txt"
# data ↩ •file.Lines "../../samples/2025/day3_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day3.txt"

# dyadic show but returns paired args
DShow ← {•Show 𝕨‿𝕩⋄ 𝕩}

Log ← {msg𝕊val:
	•Show (<msg)∾val
	val
}
RLog ← {msg𝕊val:
	•Show (msg)⋈val
	val
}

PartOne ← {𝕊lines:
	"biggest so far"Rlog big ← 2↑ line ← ⊑ lines
	sv ← •Show ⟨⟩‿⟨⟩
	line ↩ "818181911112111"
	F ← {𝕊line:
		"line" Rlog line
		"d  " Rlog d← •ParseFloat∘⋈¨ line
		"max" Rlog max← ⌈´ ¯1↓ d
		"matches" Rlog imax ← ⊑ /max=d
		"dd"Rlog dd ← (+⟜1 •Show ⊑/ imax⍷((↕≠)d))⊸↓d
		"dmax" Rlog dmax← ⌈´ dd
		"dmatches" Rlog dimax ← ⊑ /dmax=dd
		•Show •ParseFloat ∾ •Repr¨ max‿dmax
	}
	•Show +´ F¨ lines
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


# "part 1: " Log PartOne data
# "part 2: " Log PartTwo data

# sample
1‿357 SolutionValidator PartOne data
# input
# 1‿??? SolutionValidator PartOne data

# sample
# 2‿??? SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
