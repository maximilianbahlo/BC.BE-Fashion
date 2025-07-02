codeunit 5232675 "BET FN PurchHead OnAfterDel EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN T38PurchaseHeaderEH", OnAfterSendICPurchOrderOnPurchHdrDel, '', false, false)]
    local procedure "BET FN T38PurchaseHeaderEH_OnAfterSendICPurchOrderOnPurchHdrDel"(var Rec: Record "Purchase Header")
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNININVOICMgt: Codeunit "BET FN IN INVOIC Mgt";
    begin
        // [edi] Remove references on IN INVOIC (Source Document).
        BETFNININVOICMgt.UpdateINVOICOnPurchHeaderDelete(Rec);

        // [edi] Remove references on IN DESADV (Source Document).
        BETFNINDESADVMgt.UpdateINDESADVOnPurchaseDelete(Rec);
    end;
}