import LeanVerify.State
namespace LeanVerify
def qmoosa_omniverse_supremeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * qmoosa_omniverse_supremeUnitCostWei then none
  else if st.totalSupply + amount > qmoosa_omniverse_supremeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def qmoosa_omniverse_supremeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
