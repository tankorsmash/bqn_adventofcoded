cursor_eraseline ← 1⊑ •Sh "tput"‿"el" #fetch strings once
•Out cursor_eraseline ∾ 1⊑ •Sh "tput"‿"rmam" #disable linewrap, but only if you print it (I think)

data ← •file.Lines "../../samples/2025/day1.txt"
data ↩ •file.Lines "../../inputs/2025/day1.txt"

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
	starting_value ← 50
	ns ← •ParseFloat¨ (' '⊸≠)⊸/¨ {' '¨⌾(('R'⊸=𝕩)⊸/) '-'¨⌾(('L'⊸=𝕩)⊸/)𝕩}¨ lines
	+´ 0= starting_value (100⊸|∘+)` ns
}

PartTwo ← {𝕊lines:
	starting_value ← ⋈50
	ns ← •ParseFloat¨ (' '⊸≠)⊸/¨ {' '¨⌾(('R'⊸=𝕩)⊸/) '-'¨⌾(('L'⊸=𝕩)⊸/)𝕩}¨ lines
	Rotate ← {vals𝕊dir:
	 vals∾ 1↓ 100| (¯1⊑ vals)+ (×dir)×↕1+|dir
	}
	res ← +´ are_zero← 0= rotated ← starting_value Rotate˜´ ⌽ ns
	res
}

total_tests ← 0
Exp ← {str‿exp𝕊act:
	total_tests 1⊸+↩
	msg ← "Assertion failed! '"∾str∾"'"∾(@+10)∾"Expected:"∾(@+10)∾"	"∾(•Repr exp)∾(@+10)∾"Actual: "∾(@+10)∾"	"∾(•Repr act)∾(@+10)
	msg!exp≡act}

" "‿0 Exp PartTwo "L1"‿"R1"‿"L1"‿"R1"
" "‿1 Exp PartTwo "L50"‿"L1"
" "‿2 Exp PartTwo "L50"‿"L1"‿"R10"
" "‿0 Exp PartTwo "R1"‿"R1"

" "‿1 Exp PartTwo "R49"‿"R1" #FIXME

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
	err_msg!expected<answer
	•Show "Correctly at least Part "∾(•Fmt part)∾": "∾(•Fmt answer)
}

AtMostPartialSolutionValidator ← {part‿expected𝕊answer:
	err_msg ← ("Part "∾(•Fmt part)∾" is too high! Got instead: "∾(•Fmt answer))
	err_msg!expected> answer
	•Show "Correctly at most Part "∾(•Fmt part)∾": "∾(•Fmt answer)
}


# "part 1: " Log PartOne data
# "part 2: " Log PartTwo data

# sample
# 1‿??? SolutionValidator PartOne data
# input
# 1‿1081 SolutionValidator PartOne data

# sample
# 2‿6 SolutionValidator PartTwo data
# 2‿6620 AtLeastPartialSolutionValidator PartTwo data
# too low: 6620
# close: 6658
# close: 6676
# too high: 6706
# input
2‿6689 SolutionValidator PartTwo data
