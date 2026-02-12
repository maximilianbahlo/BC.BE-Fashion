/// <summary>
/// [warehouse-shipment]
/// Modules: 
/// </summary>
codeunit 5138661 "BET FN WhsePostShpt Print Func"
{
    Access = Public;
    Permissions = tabledata "Warehouse Shipment Line" = r,
                      tabledata "Warehouse Shipment Header" = r;

    /// <summary>
    /// WhsePostShipmentPrint_FN.
    /// </summary>
    /// <param name="WhseShptLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="HideDialog_P">Boolean.</param>
    /// <param name="Invoice_P">Boolean.</param>
    /// <param name="IsPosted_P">VAR Boolean.</param>
    procedure WhsePostShipmentPrint_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; HideDialog_P: Boolean; Invoice_P: Boolean; var IsPosted_P: Boolean)
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        WhsePostShipYesNoFun_LC: Codeunit "BET FN WhsePostShpt YesNo Func";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        CreateInvoice_L: Boolean;
        Invoice: Boolean;
        Selection: Integer;
        ShipLbl: Label '&Ship,,';
        ShipShipAndCreateInvoiceLbl: Label '&Ship,,Ship and &Create Invoice';
        IsHandled: Boolean;
    begin
        OnBeforeWhsePostShipmentPrint_FN(WhseShptLine_PT, HideDialog_P, Invoice_P, IsPosted_P, IsHandled);
        if IsHandled then
            exit;

        // Warenausgang buchen und drucken. Ersetzt COD5765 Whse.-Post Shipment + Print
        IsPosted_P := true;
        if WhseShptLine_PT.Find() then
            if not HideDialog_P then begin
                OnBeforeChooseSelection(WhseShptLine_PT, Selection, IsHandled);
                if not IsHandled then
                    case true of
                        // Sammelrechnung
                        WhsePostShipYesNoFun_LC.IfCombineShipment_FN(WhseShptLine_PT):
                            Selection := StrMenu(ShipLbl, 1);
                        // Umlagerungsdebitor
                        WhsePostShipYesNoFun_LC.IfTransferCustomer_FN(WhseShptLine_PT):
                            Selection := StrMenu(ShipLbl, 1);
                        // Umlagerung
                        WhseShptLine_PT."Source Type" = Database::"Transfer Line":
                            Selection := StrMenu(ShipLbl, 1);
                        else
                            Selection := StrMenu(ShipShipAndCreateInvoiceLbl, 3);
                    end;
                if Selection = 0 then
                    exit;
                CreateInvoice_L := Selection in [3];
                Invoice := (Selection = 2);
            end;

        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
            // FN Warehouse Shipment Posting
            WhsePostShipmentFN_LC.BETFNSetCreateInvoice(CreateInvoice_L);
            WhsePostShipmentFN_LC.SetPostingSettings(Invoice);
            WhsePostShipmentFN_LC.SetPrint(true);
            WhsePostShipmentFN_LC.Run(WhseShptLine_PT);
            WhsePostShipmentFN_LC.GetResultMessage();
            Clear(WhsePostShipmentFN_LC);
        end else begin
            // Cronus
            /*
            BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_L);
            WhsePostShipment.SetPostingSettings(Invoice);
            BETFNWhsePostShptFlags.SetPrintDocuments(true);
            WhsePostShipment.SetSuppressCommit(true);
            WhsePostShipment.Run(WhseShptLine_PT);
            BETFNWhsePostShptFlags.ClearBufferAndFlags();
            WhsePostShipment.GetResultMessage();
            Clear(WhsePostShipment);
            */
            Clear(BETFNWhsePostShptFuncs);
            BETFNWhsePostShptFuncs.PostWarehouseShipmentWithCronusCodeunit(WhseShptLine_PT, CreateInvoice_L, Invoice, true, true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeChooseSelection(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var Selection: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhsePostShipmentPrint_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; var HideDialog_P: Boolean; var Invoice_P: Boolean; var IsPosted_P: Boolean; var IsHandled: Boolean)
    begin
    end;
}

