
ScriptName _gkx_magreplace extends ObjectReference

;-- Properties --------------------------------------

GlobalVariable Property NumEmpty Auto Const
FormList Property mags Auto Const
FormList Property magsAlt Auto Const
Bool Property Done Auto

;-- Events ---------------------------------------

Event OnLoad()
	If (Done)
		debug.trace(self + "Skipping MagReplace because done = true")
		return 
	EndIf

	int ReplaceChance = Utility.RandomInt(0, mags.getSize()-1 +  numEmpty.getValueInt() )

	If (ReplaceChance < mags.getSize())
		debug.trace(self + ": attempting placement of " + mags.getAt(ReplaceChance))
		Self.PlaceAtMe(mags.getAt(ReplaceChance), 1, True, False, True).SetActorOwner(none)
		mags.removeAddedForm(mags.getAt(ReplaceChance))
	Else
		numEmpty.setValue(numEmpty.getValueInt()-1)
		ReplaceChance = Utility.RandomInt(0, magsAlt.getSize()-1)
		if magsAlt.getAt(ReplaceChance)
			Self.PlaceAtMe(magsAlt.getAt(ReplaceChance), 1, False, False, True)
		endIf
		debug.Trace(self + ": Placed Alt (or none), numEmpty left = " + numEmpty.getValue())
	EndIf

	Done = True
	self.Disable(false)

EndEvent





