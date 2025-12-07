data ← •file.Lines "../../samples/2025/day7.txt"
# data ↩ •file.Lines "../../samples/2025/day7_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day7.txt"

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


# •Show d←"^b^c^"
# •Show m ← (≠d)↑ /⁼ (0⊸<)⊸/⍷∾(-⟜1⋈+⟜1)¨/'^'=d
# •Show '|'¨⌾(m⊸/) d
•Out 50⥊'-'

PartOne ← {𝕊lines:
	Iter← {next𝕊line:
		•Out ⋈@+10
		"line"Rlog line
		"next"Rlog next
		prev ← /'|'=line
		"|"Rlog p ←(≠line)↑/⁼prev # pipes
		"^"Rlog c ← '^'=next
		"X"Rlog x←p∧p≠c
		"m"Rlog m ← (≠next)↑ /⁼ (0⊸≤)⊸/⍷∾(-⟜1⋈+⟜1)¨/c
		{ 0=≠/m ? #TODO x?
			"res1"Rlog line
			;
			"res2"Rlog '|'¨⌾((x+m)⊸/) next
		}
	}
	Iter˝ ⌽ {'|'¨⌾(('S'=𝕩)⊸/) 𝕩}˘ >lines
	123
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
1‿14 SolutionValidator PartOne data
# input
# 1‿??? SolutionValidator PartOne data

# sample
# 2‿??? SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
