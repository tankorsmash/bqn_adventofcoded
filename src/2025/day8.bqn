cursor_eraseline ← 1⊑ •Sh "tput"‿"el" #fetch strings once
•Out cursor_eraseline ∾ 1⊑ •Sh "tput"‿"rmam" #disable linewrap, but only if you print it (I think)

data ← •file.Lines "../../samples/2025/day8.txt"
# data ↩ •file.Lines "../../samples/2025/day8_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day8.txt"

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

# •Show / ⌈´∘∊⟜(⋈5‿5‿5)¨⟨⟨0‿0,1,2⟩,⟨5‿5,6,7⟩⟩

Dist ← {
	⌊ √ +´ ×˜ 𝕩-𝕨 #TODO remove flooring with actual input
}

PartOne ← {𝕊lines:
	"juncs" Rlog juncs ← (•ParseFloat¨ · 1⊸↓¨ 1⊸↓)¨ ((+`','⊸=)⊸⊔)¨ ','⊸∾¨ lines
	•Show ⌊´ (0⊸≠)⊸/ ⥊  tab ← Dist⌜˜ juncs
	d←=⌜˜ ↕(≠juncs)
	m←1↓↑↕(≠juncs)
	"dists"Rlog dists← tab×{n𝕊row: 1¨⌾(n⊸↑) row}´˘ m(⊑≠¨)⊸⋈˘d
	"idcs" Rlog idcs← ((0⊸≠)⊸/ (⍋⥊dists)⊏(⥊dists)) ⊐˜ ⥊dists
	cols‿rows ← ≢dists
	Iter ← {sjs‿cs𝕊idx: #seen junctions, circuits
		{ (≠juncs)=≠sjs ? sjs‿cs;
		x‿y ← xy ← {(⌊rows|idx)⋈(⌊idx÷rows)}
		sj ← ⊑⟜juncs¨ xy
		# •Show cs ↩ sj (0⊸=·⌈´∘∊·≠⊣)◶(sj∾cs)‿(⌈´∘∊·≠⊣)  cs
		res ← (sj(∾˜)sjs)‿cs
		res
		}
	}
	sjs‿cs ← (•Show ⟨⟩‿⟨⟩) Iter˜´ 11↑ ⌽ idcs
	"sjs"⊸Rlog sjs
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
