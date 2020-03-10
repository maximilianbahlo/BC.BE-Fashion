pageextension 5407733 "Posted Phys. Invt. Order Ext" extends "Posted Phys. Invt. Order"
{
    trigger OnOpenPage()
    var
        PstdPhysInvtOrderHdrFunc_LC: Codeunit "Pstd.Phys.Invt.Order.Hdr. Func";
    begin
        // beterna CLI 31.07.19...
        PstdPhysInvtOrderHdrFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 31.07.19
    end;
}
