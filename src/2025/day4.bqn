cursor_eraseline ← 1⊑ •Sh "tput"‿"el" #fetch strings once
•Out cursor_eraseline ∾ 1⊑ •Sh "tput"‿"rmam" #disable linewrap, but only if you print it (I think)

data ← •file.Lines "../../samples/2025/day4.txt"
# data ↩ •file.Lines "../../samples/2025/day4_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day4.txt"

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
	# •Show ⍉ >lines
	# •Exit •Show  ⍉ > ("abc"‿"def")
	# "OG"Rlog og ← 3‿3⥊ ↕9
	og ← >lines
	dfs ← (⌽˘⍉)‿(⍉⍉)‿(⍉⌽˘)‿⍉ # diagonal functions
	ds ← {({(≠∘⊏𝕩)⥊'.'}⊸∾ ¯1↓ ("."⊸«˘))⌾𝕏 og }¨ dfs
	# "ds"⊸Rlog¨ ds
	ofs ← ⊢‿(⌽˘)‿(⍉⌽˘)‿(⌽˘·⍉⌽˘) # ordinal functions
	os ← {("."⊸»˘)⌾𝕏 og}¨ ofs
	# "os"⊸Rlog¨ os
	+´ ⥊ ('@'=og)× <⟜4 +´ '@'=¨ ds∾os
	# "unrot" Rlog ⌽˘ '.'«˘ "rot"Rlog ⌽˘ og
	# "unrot2" Rlog ⍉⌽⍉⌽⍉⌽ ⌽˘ '.'«˘ "rot2"Rlog ⌽˘ ⍉⌽ og

	# •Show  {(⍉⌽)⍟(⊣´𝕩) ⊢´𝕩}¨ {⊐⊸(((≠𝕩)⊸-)⊸⋈¨) 𝕩} "."⊸∾˘¨ •Show (⍉⌽)⍟(↕4) •Show 3‿3⥊ ↕9
	# •Show  '.'∾˘¨ •Show (⍉⌽)⍟(↕4) >lines
}

PartTwo ← {𝕊lines:
	og ← >lines

	board ←og
	scores ← ⟨⟩
	Cond ← {𝕊board:
			dfs ← (⌽˘⍉)‿(⍉⍉)‿(⍉⌽˘)‿⍉ # diagonal functions
			ds ← {({(≠∘⊏𝕩)⥊'.'}⊸∾ ¯1↓ ("."⊸«˘))⌾𝕏 board }¨ dfs
			ofs ← ⊢‿(⌽˘)‿(⍉⌽˘)‿(⌽˘·⍉⌽˘) # ordinal functions
			os ← {("."⊸»˘)⌾𝕏 board}¨ ofs
			m← ('@'=board)× <⟜4 +´ '@'=¨ ds∾os
			0< +´ ⥊ m
	}
	Iter ← {𝕊board:
			dfs ← (⌽˘⍉)‿(⍉⍉)‿(⍉⌽˘)‿⍉ # diagonal functions
			ds ← {({(≠∘⊏𝕩)⥊'.'}⊸∾ ¯1↓ ("."⊸«˘))⌾𝕏 board }¨ dfs
			ofs ← ⊢‿(⌽˘)‿(⍉⌽˘)‿(⌽˘·⍉⌽˘) # ordinal functions
			os ← {("."⊸»˘)⌾𝕏 board}¨ ofs
		m← ('@'=board)× <⟜4 +´ '@'=¨ ds∾os
		score ← +´ ⥊ m
		scores ∾⟜score↩

		'.'¨⌾((/⥊m)⊸⊏⟜⥊) board
	}
	Iter •_while_ Cond og
	+´ scores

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


"part 1: " RLog PartOne data
# "part 2: " Log PartTwo data

# sample
# 1‿13 SolutionValidator PartOne data
# input
# 1‿1416 SolutionValidator PartOne data

# sample
2‿43 SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
