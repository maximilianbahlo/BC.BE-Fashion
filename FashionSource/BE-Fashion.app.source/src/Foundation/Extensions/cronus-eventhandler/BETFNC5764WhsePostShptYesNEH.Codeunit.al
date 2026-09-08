/// <summary>
/// Codeunit contains event subscribers for codeunit 5764 "Whse.-Post Shipment (Yes/No)".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407862 "BET FN C5764WhsePostShptYesNEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment (Yes/No)", OnBeforeConfirmWhseShipmentPost, '', false, false)]
    local procedure WhsePostShipmentYesNo_OnBeforeConfirmWhseShipmentPost(var WhseShptLine: Record "Warehouse Shipment Line"; var HideDialog: Boolean; var Invoice: Boolean; var IsPosted: Boolean)
    var
        WhsePostShipYesNoFun_LC: Codeunit "BET FN WhsePostShpt YesNo Func";
    begin
        // [cronus-object-functions] Warenausgang buchen mit SuppressCommit. Ersetzt codeunit 5764 "Whse.-Post Shipment (Yes/No)".
        WhsePostShipYesNoFun_LC.WhsePostShipmentYesNo_FN(WhseShptLine, HideDialog, Invoice, IsPosted);
    end;
}

