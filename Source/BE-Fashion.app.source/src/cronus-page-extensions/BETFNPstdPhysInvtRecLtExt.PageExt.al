/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407732 "BET FN Pstd PhysInvtRec Lt Ext" extends "Posted Phys. Invt. Rec. List"
{
    trigger OnOpenPage()
    var
        PstdPhysInvtRecHdrFc_LC: Codeunit "BET FN PstdPhysInvtRecHdr Func";
    begin
        // beterna CLI 31.07.19...
        PstdPhysInvtRecHdrFc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ..beterna CLI 31.07.19
    end;
}
