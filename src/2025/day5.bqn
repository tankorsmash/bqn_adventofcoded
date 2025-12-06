cursor_eraseline ← 1⊑ •Sh "tput"‿"el" #fetch strings once
•Out cursor_eraseline ∾ 1⊑ •Sh "tput"‿"rmam" #disable linewrap, but only if you print it (I think)

data ← •file.Lines "../../samples/2025/day5.txt"
# data ↩ •file.Lines "../../samples/2025/day5_alt.txt"
# data ↩ •file.Lines "../../inputs/2025/day5.txt"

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

SLog ← {msg𝕊val:
	•Show (msg)
	val
}

PartOne ← {𝕊lines:
	d ← 3‿5
	n ← 5
	F ← {n𝕊min‿max:
		(min≤n)∧(n≤max)
	}
	# •Show n F d
	# •Exit 0
	rr‿ri ← 1⊸↓⌾(1⊸⊑) (+` 0=≠¨)⊸⊔ lines
	"r"Rlog r←  •ParseFloat⚇1 1⊸↓⌾(1⊸⊑)¨ (+` '-'⊸=)⊸⊔¨ rr
	"i"Rlog i← •ParseFloat¨ ri
	+´ {0≠≠/ 𝕩⊸F¨ r}¨ i
}

Iter ← {
		lmin‿lmax𝕊ranges:
			# "ranges"Rlog ranges
			d←lmin‿lmax
			# {0=≠ranges ?
			# 	d∾ranges;
			# 	# (min‿max)⊸∾⍟((•Show 0≠d⊸<¨)¨) ranges
			# 	"huh"Rlog 0≠{𝕊r: d<¨r}¨ ranges
			# 	ranges
			# }
			{0=≠ranges ?
				(<d)∾ranges;

				es_mask ← /{𝕊rmin‿rmax: # extend smallest
						(lmin>rmin) ∧ (lmin<rmax) ∧ (lmax>rmax)
				}¨ranges

				ss_mask ← /{𝕊rmin‿rmax: # shrink smallest
						# (lmin>rmin) ∧ (lmin<rmax) ∧ (lmax>rmax)
						(lmin<rmin) ∧ (lmin<rmax) ∧ (lmax>rmin) ∧ (lmax<rmax)
				}¨ranges

				{(0=≠es_mask)∧(0=≠ss_mask) ?
					∧ (<d)∾ranges;
					{(0=≠ss_mask) ?
						{ ({𝕊rmin‿rmax: rmin‿lmax}¨⌾(es_mask⊸⊏) ranges)⍟(0⊸≠≠) es_mask};
						{ ({𝕊rmin‿rmax: lmin‿rmax}¨⌾(ss_mask⊸⊏) ranges)⍟(0⊸≠≠) ss_mask}
					}
				}
			}

		; 𝕨𝕊𝕩: •Out 50⥊'.'⋄ •Out "invalid args:"⋄ "𝕨"RLog 𝕨⋄ "𝕩"Rlog 𝕩⋄!0
	}

PartTwo ← {𝕊lines:
	rr‿ri ← 1⊸↓⌾(1⊸⊑) (+` 0=≠¨)⊸⊔ lines
	BuildRange ← {𝕨+↕ 𝕨¬˜𝕩}
	r← •ParseFloat⚇1 1⊸↓⌾(1⊸⊑)¨ (+` '-'⊸=)⊸⊔¨ rr
	first‿rest ← (1⊸↑⋈1⊸↓)r
	+´ ¬˜´¨ first (Iter´) rest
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
# 1‿3 SolutionValidator PartOne data
# input
# 1‿??? SolutionValidator PartOne data

total_tests ← 0
Exp ← {str‿exp𝕊act:
	total_tests 1⊸+↩
	msg ← "Assertion failed! '"∾str∾"'"∾(@+10)∾"Expected:"∾(@+10)∾"	"∾(•Repr exp)∾(@+10)∾"Actual: "∾(@+10)∾"	"∾(•Repr act)∾(@+10)
	msg!exp≡act}
"simple"‿⟨3‿5⟩Exp 3‿5 Iter ⟨⟩
"second"‿⟨3‿5, 10‿15⟩ Exp 10‿15 Iter ⟨3‿5⟩

"extend smallest"‿⟨3‿6, 10‿15⟩ Exp 4‿6 Iter ⟨3‿5, 10‿15⟩
"extend largest"‿⟨3‿5, 10‿20⟩ Exp 14‿20 Iter ⟨3‿5, 10‿15⟩
"shrink smallest"‿⟨1‿5, 10‿15⟩ Exp 1‿4 Iter ⟨3‿5, 10‿15⟩
"shrink largest"‿⟨3‿5, 5‿15⟩ Exp 5‿11 Iter ⟨3‿5, 10‿15⟩
•Show "Passes: "∾ •Fmt total_tests

# sample
2‿14 SolutionValidator PartTwo data
# input
# 2‿??? SolutionValidator PartTwo data
