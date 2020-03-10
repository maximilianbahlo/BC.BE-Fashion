pageextension 5407735 "Posted Phys. Invt. Rec. Ext" extends "Posted Phys. Invt. Recording"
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
