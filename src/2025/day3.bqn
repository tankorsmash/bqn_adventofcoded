data ← •file.Lines "../../samples/2025/day3.txt"
# data ↩ •file.Lines "../../samples/2025/day3_alt.txt"
data ↩ •file.Lines "../../inputs/2025/day3.txt"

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
	F ← {𝕊line:
		 d← •ParseFloat∘⋈¨ line
		 max← ⌈´ ¯1↓ d
		 imax ← ⊑ /max=d
		 dd ← (+⟜1 ⊑/ imax⍷((↕≠)d))⊸↓d
		 dmax← ⌈´ dd
		 dimax ← ⊑ /dmax=dd
		•ParseFloat ∾ •Repr¨ max‿dmax
	}
	•Show +´ F¨ lines
}

PartTwo ← {𝕊lines:
	F ← {𝕊line:
		 d← •ParseFloat∘⋈¨ line
		 •Show - ⌽ ↕3
		 F ← {
			 pmax← ⌈´ 𝕩↓ d
			 pimax ← d⊐pmax 
			 d ↩ (+⟜1 ⊑/ pimax⍷(↕≠d))⊸↓d
			 pmax
			}

		•ParseFloat ∾ •Repr¨ F¨ - ⌽ ↕12
	}
	•Show +´ "nums" Rlog F¨ lines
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
# 1‿357 SolutionValidator PartOne data
# input
# 1‿??? SolutionValidator PartOne data

# sample
# 2‿3121910778619 SolutionValidator PartTwo data
# input
2‿169347417057382 SolutionValidator PartTwo data
