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
	+´ {{d𝕊𝕩: 𝕏´d}´ ((¯1⊸↓)⋈(¯1⊸⊑)) 𝕩}˘ ⍉ •BQN¨ data ← > Parse¨  {'×'¨⌾(('*'=𝕩)⊸/) 𝕩}¨ lines
}

PartTwo ← {𝕊lines:
	lines {'×'¨⌾(('*'=𝕩)⊸/) 𝕩}¨↩
	"mask"Rlog mask ←+` (≠lines)= +˝ ' '= >lines
	# •Show  {d𝕊𝕩: (•BQN 𝕩)´ •BQN˘ •Show ⍉ > "d"Rlog d}´ ((¯1⊸↓)⋈(¯1⊸⊑)) 1⊏   •Show (1⊸↓)¨⌾(1⊸↓)  •Show ⍉> mask⊸⊔¨ lines
	•Show  +´ { {d𝕊𝕩: (•BQN 𝕩)´ •BQN˘ ⍉ > "d"Rlog d}´ ((¯1⊸↓)⋈(¯1⊸⊑)) 𝕩}˘      (1⊸↓)¨⌾(1⊸↓)  •Show ⍉> mask⊸⊔¨ lines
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
# 1‿4277556 SolutionValidator PartOne data
# input
# 1‿5346286649122 SolutionValidator PartOne data

# sample
2‿3263827 SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
