import Target
import Conjectures.GravgaardLeeUpperLower

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk x
  obtain ⟨d, e, hd, he, n, hn⟩ := GravgaardLeeUpperLower.conjecture_2_6_digits hk x
  have hd0 := fun i => (hd i).1
  have he0 := fun i => hk.trans (he i)
  refine ⟨GravgaardLeeLargeLuroth.value d, ⟨d, ⟨hd0, ?_⟩, fun i => (hd i).2⟩,
    GravgaardLeeLargeLuroth.value e, ⟨e, ⟨he0, ?_⟩, he⟩, n, hn⟩
  · have h := GravgaardLeeLargeLuroth.value_hasSum d hd0
    unfold GravgaardLeeLargeLuroth.sourceTerm at h
    simpa only [one_div] using h
  · have h := GravgaardLeeLargeLuroth.value_hasSum e he0
    unfold GravgaardLeeLargeLuroth.sourceTerm at h
    simpa only [one_div] using h
