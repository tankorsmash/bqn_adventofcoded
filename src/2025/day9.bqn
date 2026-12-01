data ← •file.Lines "../../samples/2025/day9.txt"
# data ↩ •file.Lines "../../samples/2025/day9_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day9.txt"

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
	•Show > reds ← •ParseFloat⚇1 1⊸↓¨¨ 1⊸↓¨ (+`','⊸=¨)⊸⊔¨ ","⊸∾¨ lines # turn file into a list of pairs of ints
	•Show d← +´∘|∘-⌜˜ •Show reds #'d' is a grid of distances between all the #s
	rows ← ≠reds # number of #s
	•Show ×´ 1+ (|-)´ (⊑⟜reds)¨⊑ (rows⊸| ⋈ ⌊∘÷⟜rows)¨ /⥊(⌈´⥊d)=d # find the smallest distance, translate it back into the two positions, and calculate the area
}

PartTwo ← {𝕊lines:
	•Show > reds ← •ParseFloat⚇1 1⊸↓¨¨ 1⊸↓¨ (+`','⊸=¨)⊸⊔¨ ","⊸∾¨ lines
	# •Show d← {(+´•Show ) | (•Show 𝕨)-(•Show 𝕩)}⌜˜ reds
	•Show d← +´∘|∘-⌜˜ •Show reds
	# "mxmy" Rlog mx‿my ← ((⌈´0⊸⊑¨)⋈(⌊´1⊸⊑¨)) •Show reds
	" rows" Rlog rows ← ≠reds
	•Show ×´ "diff" Rlog 1+ (|-)´ "corners" Rlog (⊑⟜reds)¨⊑ (rows⊸| ⋈ ⌊∘÷⟜rows)¨ •Show /⥊(⌈´⥊d)=d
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
1‿50 SolutionValidator PartOne data
# input
# 1‿4749929916 SolutionValidator PartOne data

# sample
# 2‿24 SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
