data ← •file.Lines "../../samples/2025/day6.txt"
# data ↩ •file.Lines "../../samples/2025/day6_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day6.txt"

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
	Parse ← {𝕊line:
		mask ←(' '=line)× (»≠⊢) ' '= line
		(0≠≠¨)⊸/ ((/' '⊸≠)⊸⊏)¨ (+` mask)⊸⊔ line
	}
	•Show +´ {{d𝕊𝕩: 𝕏´d}´ ((¯1⊸↓)⋈(¯1⊸⊑)) 𝕩}˘ ⍉ •BQN¨ data ← > Parse¨  {'×'¨⌾(('*'=𝕩)⊸/) 𝕩}¨ lines
	# "line" Rlog line
	# "   v" Rlog ∾•Fmt¨ v
	# "   v" Rlog ∾•Fmt¨ vmask×v
	•Exit 0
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
# 1‿??? SolutionValidator PartOne data
# input
# 1‿??? SolutionValidator PartOne data

# sample
# 2‿??? SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
