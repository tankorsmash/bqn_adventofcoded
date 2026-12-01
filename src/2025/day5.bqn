cursor_eraseline ← 1⊑ •Sh "tput"‿"el" #fetch strings once
•Out cursor_eraseline ∾ 1⊑ •Sh "tput"‿"rmam" #disable linewrap, but only if you print it (I think)

data ← •file.Lines "../../samples/2025/day5.txt"
# data ↩ •file.Lines "../../samples/2025/day5_alt.txt"
data ↩ •file.Lines "../../inputs/2025/day5.txt"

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
	rr‿ri ← 1⊸↓⌾(1⊸⊑) (+` 0=≠¨)⊸⊔ lines
	"r"Rlog r←  •ParseFloat⚇1 1⊸↓⌾(1⊸⊑)¨ (+` '-'⊸=)⊸⊔¨ rr
	"i"Rlog i← •ParseFloat¨ ri
	+´ {0≠≠/ 𝕩⊸F¨ r}¨ i
}

# ExtSm←{nmin‿nmax𝕊rmin‿rmax: (nmin≥rmin)∧(nmin≤rmax)∧(nmax≥rmax)} #extendsmallest
# ShkSm←{nmin‿nmax𝕊rmin‿rmax: (nmax≥rmin)∧(nmax≤rmax)∧(nmin≤rmin)} #shrinksmallest
# ExtRtM←{nmin‿nmax𝕊rmin‿rmax: (nmin≤rmax)∧(nmax≥rmax)} # extend right
ExtRtM←{nmin‿nmax𝕊rmin‿rmax: (nmax≥rmax)∧(nmin≤rmax)} # extend right
ExtLfM←{nmin‿nmax𝕊rmin‿rmax: (nmin≤rmin)∧(nmin≤rmax)} # extend left

iter_run ← 0
Iter ← {
	nmin‿nmax𝕊ranges:
		iter_run 1⊸+↩
		•Out 50⥊ "Iter "⊸∾⟜(∾⟜" ")˜ •Fmt iter_run
		d←nmin‿nmax
		{0=≠ranges ? •Show "empty"⋄ d<⊸∾ranges;

			es_mask ← d⊸ExtRtM¨ranges
			ss_mask ← d⊸ExtLfM¨ranges

			"rngs"Rlog ranges
			"  d" Rlog d
			"esm" Rlog es_mask
			"ssm" Rlog ss_mask
			{(0=≠/es_mask)∧(0=≠/ss_mask) ?
				•Show "empty2"
				 ∧ (<d)∾ranges;

				{"total"Rlog (es_mask)≠○(≠/)(ss_mask) ?

					•Show "side"
					{ (ranges ↩ {𝕊rmin‿rmax: rmin‿nmax}¨⌾((/es_mask)⊸⊏) ranges)⍟(0⊸≠≠) /es_mask}
					{ (ranges ↩ {𝕊rmin‿rmax: nmin‿rmax}¨⌾((/ss_mask)⊸⊏) ranges)⍟(0⊸≠≠) /ss_mask}
					ranges;

					•Show "both"
					# "ranges"Rlog ranges
					# "masks"Rlog es_mask‿ss_mask
					# "matches"⊸Rlog¨ (/(es_mask+ss_mask))⊏ranges

					# esmin‿esmax ← (/es_mask)⊑ranges
					# ssmin‿ssmax ← (/ss_mask)⊑ranges
					esses ← (/es_mask)⊏ranges
					ssess ← (/ss_mask)⊏ranges

					# j_mask ← {𝕊rmin‿rmax:
					# 	(esmin≤rmin) ∧ (ssmax≥rmax)
					# }¨ranges

					J_masks ← {(esmin‿esmax)‿(ssmin‿ssmax)𝕊rmin‿rmax: (esmin≤rmin) ∧ (ssmax≥rmax) }
					(j_masks¨⟜ranges)¨ esses‿ssess
					∧ "res"Rlog ((¬j_mask)/ranges)∾ ⟨esmin‿ssmax⟩
				}
			}
		}

	; 𝕨𝕊𝕩: •Out 50⥊'.'⋄ •Out "invalid args:"⋄ "𝕨"RLog 𝕨⋄ "𝕩"Rlog 𝕩⋄!0
}

PartTwo ← {𝕊lines:
	•Out ⋈(@+10)
	•Out 50⥊'-'
	rr‿ri ← 1⊸↓⌾(1⊸⊑) (+` 0=≠¨)⊸⊔ lines
	r← •ParseFloat⚇1 1⊸↓⌾(1⊸⊑)¨ (+` '-'⊸=)⊸⊔¨ rr
	+´ ¬˜´¨ ⟨⟩ Iter´ r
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
	err_msg ← ("Part "∾(•Fmt part)∾" answer is too high!"∾(@+10)∾"Got instead: "∾(•Fmt answer))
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

# "simple"‿⟨3‿5⟩Exp 3‿5 Iter ⟨⟩
# "second"‿⟨3‿5, 10‿15⟩ Exp 10‿15 Iter ⟨3‿5⟩
#
# "same"‿⟨3‿5, 10‿15⟩ Exp 10‿10 Iter ⟨3‿5, 10‿15⟩
# "same but new"‿⟨3‿5, 9‿9, 10‿15⟩ Exp 9‿9 Iter ⟨3‿5, 10‿15⟩
# "same but new with dupe"‿⟨2‿5, 10‿15, 16‿16⟩ Exp 2‿4 Iter 16‿16 Iter ⟨3‿5, 10‿15⟩
# "same extending"‿⟨3‿5, 10‿15, 16‿16, 17‿17⟩ Exp 17‿17 Iter 16‿16 Iter ⟨3‿5, 10‿15⟩
# "same solo"‿⟨16‿16, 17‿17⟩ Exp 17‿17 Iter 16‿16 Iter ⟨⟩
"same solo both"‿⟨16‿19⟩ Exp 16‿19 Iter ⟨16‿16, 17‿17⟩
#
# "dupe"‿⟨3‿5, 10‿15⟩ Exp 10‿15 Iter ⟨3‿5, 10‿15⟩
# "dupe2"‿⟨3‿5, 10‿15⟩ Exp 14‿15 Iter ⟨3‿5, 10‿15⟩
# "dupe3"‿⟨3‿5, 10‿15⟩ Exp 15‿15 Iter ⟨3‿5, 10‿15⟩
# "dupe4"‿⟨3‿5, 10‿15⟩ Exp 10‿10 Iter ⟨3‿5, 10‿15⟩
# "dupe5"‿⟨3‿5, 10‿15⟩ Exp 3‿5 Iter ⟨3‿5, 10‿15⟩
#
# "extend smallest"‿⟨3‿6, 10‿15⟩ Exp 4‿6 Iter ⟨3‿5, 10‿15⟩
# "extend largest"‿⟨3‿5, 10‿20⟩ Exp 14‿20 Iter ⟨3‿5, 10‿15⟩
# "extend mid"‿⟨3‿4, 6‿9, 11‿15⟩ Exp 6‿9 Iter ⟨3‿4, 6‿8, 11‿15⟩
#
# "shrink smallest"‿⟨1‿5, 10‿15⟩ Exp 1‿4 Iter ⟨3‿5, 10‿15⟩
# "shrink largest"‿⟨3‿15⟩ Exp 5‿11 Iter ⟨3‿5, 10‿15⟩
# "shrink mid"‿⟨3‿4, 5‿9, 10‿15⟩ Exp 5‿8 Iter ⟨3‿4, 6‿9, 10‿15⟩
#
# "join min"‿⟨3‿15⟩ Exp 4‿11 Iter ⟨3‿5, 10‿15⟩
# "join many"‿⟨3‿15⟩ Exp 4‿11 Iter ⟨3‿5, 6‿7, 10‿15⟩
# "join outside many"‿⟨1‿2, 3‿15⟩ Exp 4‿11 Iter ⟨1‿2, 3‿5, 6‿7, 10‿15⟩
# "join many many"‿⟨3‿11, 12‿15⟩ Exp 4‿11 Iter ⟨3‿5, 6‿7, 9‿11, 12‿15⟩

•Show "Passes: "∾ •Fmt total_tests

•Exit 0

# sample
# 2‿14 SolutionValidator PartTwo data
# input
# too high: 438668280334913
# too high: 373622894748082
2‿373622894748082 AtMostPartialSolutionValidator PartTwo data
# 2‿??? SolutionValidator PartTwo data
