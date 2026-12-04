data ← •file.Lines "../../samples/2026/day3.txt"
# data ↩ •file.Lines "../../samples/2026/day3_alt.txt"
data ↩ •file.Lines "../../inputs/2026/day3.txt"
•term.OutRaw 1⊑ •Sh "tput"‿"rmam"
# •Exit •Show 123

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

# •Exit •Show ↓↕5
PartOne ← {𝕊lines:
	start ← •Monotime @
	# •Exit •Show >⍉∘⌽⍟(↕4) •Show >lines
	GenSquares ← {scale𝕊src: (scale×(1‿0)‿(0‿1)‿(1‿1))⊸+˘ src}
	max ← ≠lines
	# •Show to_finds ← {𝕩 GenSquares  <1‿2}¨ ↕max
	crds←  < (⥊m)/⥊(↕∘≢) m←'#'= >lines
	res ←+´ {𝕊c‿crds:
		# tfs ← (c⊸{𝕩 GenSquares  <𝕨}¨ 1↓↕max)
		# +´ tfs {tf𝕊𝕩:  3=+´ ( crds)∊˜  tf }¨ <c
		y‿x ← c
		≠ /⟜crds (crds)⊸∊˜  >c<⊸+ ⌊0.5⊸+ √⁼ ⊒∘⊐⊸/ +´˘ ⍉√ -⟜c ⍉/⟜crds ⌈´˘⍉c=⍉crds
	}˘ >¨ >(¯1⊸↓∘↓)⊸(⋈˜¨)> crds
	end ← •Monotime @
	•Show •Fmt⊸∾⟜" seconds" ⌊⌾(1000⊸×)end-start
	res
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
