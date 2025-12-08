data ← •file.Lines "../../samples/2025/day7.txt"
# data ↩ •file.Lines "../../samples/2025/day7_alt.txt"
data ↩ •file.Lines "../../inputs/2025/day7.txt"

nl ← @+10

# dyadic show but returns paired args
DShow ← {•Show 𝕨‿𝕩⋄ 𝕩}

Log ← {msg𝕊val:
	•Show (<msg)∾val
	val
}
RLog ← {silence‿msg𝕊val:val;
	msg𝕊val:
	•Show msg⋈val
	val
}

PartOne ← {𝕊lines:
	Iter← {next𝕊sum‿line:
		•Out ⋈@+10
		"line"Rlog line
		"next"Rlog next
		prev ← /'|'=line
		"   |"Rlog p ←(≠line)↑/⁼prev # pipes
		"   ^"Rlog c ← '^'=next
		"   X"Rlog x←p≠c∧p
		"nsum"Rlog nsum ← +´ p∧p=c #newsum
		"newp"Rlog newp ← (≠next)↑ /⁼ (0⊸≤)⊸/⍷∾ (-⋈+)⟜1¨/c #next pipes
		{ 0=≠/(x∨newp) ?
			"cant have any added"!0=nsum
			"res1"Rlog sum‿next
			;
			"res2"Rlog (nsum+sum)⋈ ('|'¨⌾((x+newp)⊸/) next)
		}
	}
	⊑ { 0‿(⊏𝕨) Iter ˝ 𝕩}´ 1(↑⋈↓) ⌽ {'|'¨⌾(('S'=𝕩)⊸/) 𝕩}˘ >lines
}

PartTwoSecond ← {𝕊lines:
	Iter← {next𝕊ps‿line:
		c ← '^'=next
		nc←(«+»)c×ps
		((¬c)×nc+ps)‿next
	}
	+´ ⊑ { (1⌾((⌊·÷⟜2≠)⊸⊑) (≠𝕩)⥊0)‿(⊏𝕨) Iter ˝ 𝕩}´ 1(↑⋈↓)  ⌽ >lines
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
# 1‿21 SolutionValidator PartOne data
# input
# 1‿1490 SolutionValidator PartOne data

# sample
# 2‿40 SolutionValidator PartTwo data
# 2‿40 SolutionValidator PartTwoSecond data
# input
2‿3806264447357 SolutionValidator PartTwoSecond data
