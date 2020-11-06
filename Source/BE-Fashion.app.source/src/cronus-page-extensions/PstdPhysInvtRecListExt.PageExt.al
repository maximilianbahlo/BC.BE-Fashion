/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407732 "Pstd Phys. Invt. Rec. List Ext" extends "Posted Phys. Invt. Rec. List"
{
    trigger OnOpenPage()
    var
        PstdPhysInvtRecHdrFc_LC: Codeunit "Pstd. Phys. Invt. Rec. Hdr Fc.";
    begin
        // beterna CLI 31.07.19...
        PstdPhysInvtRecHdrFc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ..beterna CLI 31.07.19
    end;
}
