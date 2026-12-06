import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_omniverse_supreme_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_omniverse_supremeMint st amt val = none := by
  simp [qmoosa_omniverse_supremeMint, hLock]

theorem qmoosa_omniverse_supreme_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_omniverse_supremeUnitCostWei) : qmoosa_omniverse_supremeMint st amt val = none := by
  unfold qmoosa_omniverse_supremeMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_omniverse_supreme_zero_owner_rejected (st : ContractState) :
    qmoosa_omniverse_supremeAcceptOwner st 0 = none := by
  simp [qmoosa_omniverse_supremeAcceptOwner]
end LeanVerify
