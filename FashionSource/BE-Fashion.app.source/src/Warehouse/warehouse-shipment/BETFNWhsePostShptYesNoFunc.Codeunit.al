/// <summary>
/// [warehouse-shipment]
/// Modules: 
/// </summary>
codeunit 5138660 "BET FN WhsePostShpt YesNo Func"
{
    Access = Public;
    Permissions = tabledata "Sales Header" = r,
                      tabledata "Warehouse Shipment Header" = r,
                      tabledata "Warehouse Shipment Line" = r;

    /// <summary>
    /// WhsePostShipmentYesNo_FN.
    /// </summary>
    /// <param name="WhseShptLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="HideDialog_P">VAR Boolean.</param>
    /// <param name="Invoice_P">VAR Boolean.</param>
    /// <param name="IsPosted_P">VAR Boolean.</param>
#pragma warning disable AA0150
    procedure WhsePostShipmentYesNo_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; var HideDialog_P: Boolean; var Invoice_P: Boolean; var IsPosted_P: Boolean)
#pragma warning restore AA0150
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        CreateInvoice_L: Boolean;
        Invoice_L: Boolean;
        Selection_L: Integer;
        ShipShipAndCreateInvoiceTxt: Label '&Ship,,Ship and &Create Invoice';
        ShipTxt: Label '&Ship';
        IsHandled: Boolean;
    begin
        OnBeforeWhsePostShipmentYesNo_FN(WhseShptLine_PT, HideDialog_P, Invoice_P, IsPosted_P, IsHandled);
        if IsHandled then
            exit;

        // Warenausgang buchen. Ersetzt COD5764 Whse.-Post Shipment (Yes/No)
        IsPosted_P := true;
        if WhseShptLine_PT.Find() then
            if not HideDialog_P then begin
                OnBeforeChooseSelection(WhseShptLine_PT, Selection_L, IsHandled);
                if not IsHandled then
                    case true of
                        // Sammelrechnung
                        IfCombineShipment_FN(WhseShptLine_PT):
                            Selection_L := StrMenu(ShipTxt, 1);
                        // Umlagerungsdebitor
                        IfTransferCustomer_FN(WhseShptLine_PT):
                            Selection_L := StrMenu(ShipTxt, 1);
                        // Umlagerung
                        WhseShptLine_PT."Source Type" = Database::"Transfer Line":
                            Selection_L := StrMenu(ShipTxt, 1);
                        else
                            Selection_L := StrMenu(ShipShipAndCreateInvoiceTxt, 3);
                    end;

                if Selection_L = 0 then
                    exit;
                CreateInvoice_L := Selection_L in [3];
                Invoice_L := (Selection_L = 2);
            end;

        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
            // FN Warehouse Shipment Posting
            WhsePostShipmentFN_LC.BETFNSetCreateInvoice(CreateInvoice_L);
            WhsePostShipmentFN_LC.SetPostingSettings(Invoice_L);
            WhsePostShipmentFN_LC.SetPrint(false);
            WhsePostShipmentFN_LC.Run(WhseShptLine_PT);
            WhsePostShipmentFN_LC.GetResultMessage();
            Clear(WhsePostShipmentFN_LC);
        end else begin
            /*
            BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_L);
            WhsePostShipment.SetPostingSettings(Invoice_L);
            BETFNWhsePostShptFlags.SetPrintDocuments(false);
            WhsePostShipment.SetSuppressCommit(true);
            WhsePostShipment.Run(WhseShptLine_PT);
            BETFNWhsePostShptFlags.ClearBufferAndFlags();
            WhsePostShipment.GetResultMessage();
            Clear(WhsePostShipment);
            */
            Clear(BETFNWhsePostShptFuncs);
            BETFNWhsePostShptFuncs.PostWarehouseShipmentWithCronusCodeunit(WhseShptLine_PT, CreateInvoice_L, Invoice_L, false, true);
        end;
    end;

    /// <summary>
    /// IfCombineShipment_FN.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">Record "Warehouse Shipment Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IfCombineShipment_FN(WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // Sammelrechnung
        if WarehouseShipmentLine_PT."Source Type" = Database::"Sales Line" then
            SalesHeader_LT.Get(WarehouseShipmentLine_PT."Source Subtype", WarehouseShipmentLine_PT."Source No.");
        exit(SalesHeader_LT."Combine Shipments");
    end;

    /// <summary>
    /// IfTransferCustomer_FN.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">Record "Warehouse Shipment Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IfTransferCustomer_FN(WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // Umlagerungsdebitor
        if WarehouseShipmentLine_PT."Source Type" = Database::"Sales Line" then
            SalesHeader_LT.Get(WarehouseShipmentLine_PT."Source Subtype", WarehouseShipmentLine_PT."Source No.");
        exit(SalesHeader_LT."BET FN Transfer Customer");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeChooseSelection(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var Selection: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhsePostShipmentYesNo_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; var HideDialog_P: Boolean; var Invoice_P: Boolean; var IsPosted_P: Boolean; var IsHandled: Boolean)
    begin
    end;
}

