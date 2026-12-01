cursor_eraseline ← 1⊑ •Sh "tput"‿"el" #fetch strings once
•Out cursor_eraseline ∾ 1⊑ •Sh "tput"‿"rmam" #disable linewrap, but only if you print it (I think)

data ← •file.Lines "../../samples/2025/day10.txt"
# data ↩ •file.Lines "../../samples/2025/day10_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day10.txt"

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
	Iter ← {𝕊line: 
		# •Show∘(≠⊸⋈)¨ ⊔ "[](){}"⊐ •Show line

		ToSection ← {c𝕊l:
			m← {𝕨+↕(1+𝕩-𝕨) }´ (⌊´⋈⌈´)/(≠c)≠c⊐ l
			m⊏l
		}
		Split ← {char𝕊string: 1↓¨ 1↓ (+`char⊸=)⊸⊔ char∾ string}
		"line" Rlog line
		# •Show ']'∾˜ '['∾⥊⟜'.' num_lights ← -⟜2 ≠ "[]" ToSection line
		nl ← -⟜2 ≠ raw_target← "[]" ToSection line #num_lights
		"initial config" Rlog initial ← ⥊⟜0 nl
		"target" Rlog target←'#'=(¯1⊸↓ 1⊸↓) raw_target
		rb ← (¯1⊸↓ 1⊸↓)¨ ' ' Split"()" ToSection line #raw buttons
		PF ← •ParseFloat
		schs← ∾ {{nl⊸↑/⁼(•ParseFloat¨)𝕩}¨ ','⊸Split¨ ' '⊸Split 𝕩}¨ rb

		•Show¨ (⋈˜)¨⟜(↕≠) schs
		# •Out "----"
		# •Show •rand.Deal nl
		# •Out "----"

		•Out 50⥊'-'
		"tp" Rlog tp←   +´ •Show ⊑⟜schs¨ •Show  1‿3‿5‿5 #to press
		•Out 50⥊'-'
		"tp2" Rlog tp2← +´ •Show ⊑⟜schs¨ ⊏ 100‿4 •rand.Range nl #to press
		•Out 50⥊'-'
		# "to press" Rlog tp← +˝ > schs
		"output" Rlog  ∾´ ".#"⊸(⊏˜)¨ 2| initial + tp2

		•Out "pressing buttons"



		joltage ← (•ParseFloat¨ ','⊸Split) (¯1⊸↓  1⊸↓) "{}" ToSection line
		•Exit 0
	}
	•Show∘Iter¨ lines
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
