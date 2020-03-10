codeunit 5138660 "Whse.-Post Ship. (Yes/No) Fun."
{

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure WhsePostShipmentYesNo_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; var HideDialog_P: Boolean; var Invoice_P: Boolean; var IsPosted_P: Boolean)
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        Selection_L: Integer;
        CreateInvoice_L: Boolean;
        Invoice_L: Boolean;
        ShipShipAndCreateInvoiceTxt: Label '&Ship,,Ship and &Create Invoice';
        ShipTxt: Label '&Ship';
    begin
        // beterna SKe 16.05.2019
        // Warenausgang buchen. Ersetzt COD5764 Whse.-Post Shipment (Yes/No)
        IsPosted_P := true;
        with WhseShptLine_PT do begin
            if Find() then
                if not HideDialog_P then begin
                    case true of
                        // Sammelrechnung
                        IfCombineShipment_FN(WhseShptLine_PT):
                            Selection_L := StrMenu(ShipTxt, 1);
                        // Umlagerungsdebitor
                        IfTransferCustomer_FN(WhseShptLine_PT):
                            Selection_L := StrMenu(ShipTxt, 1);
                        // Umlagerung
                        "Source Type" = Database::"Transfer Line":
                            Selection_L := StrMenu(ShipTxt, 1);
                        else
                            Selection_L := StrMenu(ShipShipAndCreateInvoiceTxt, 3);
                    end;
                    if Selection_L = 0 then
                        exit;
                    CreateInvoice_L := Selection_L in [3];
                    Invoice_L := (Selection_L = 2);
                end;
            // FN Warenausgangsbuchung
            WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_L);
            WhsePostShipmentFN_LC.SetPostingSettings(Invoice_L);
            WhsePostShipmentFN_LC.SetPrint(false);
            WhsePostShipmentFN_LC.Run(WhseShptLine_PT);
            WhsePostShipmentFN_LC.GetResultMessage();
            Clear(WhsePostShipmentFN_LC);
        end;
    end;

    [Scope('OnPrem')]
    procedure IfCombineShipment_FN(WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // Sammelrechnung
        if WarehouseShipmentLine_PT."Source Type" = Database::"Sales Line" then
            SalesHeader_LT.Get(WarehouseShipmentLine_PT."Source Subtype", WarehouseShipmentLine_PT."Source No.");
        exit(SalesHeader_LT."Combine Shipments");
    end;

    [Scope('OnPrem')]
    procedure IfTransferCustomer_FN(WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // Umlagerungsdebitor
        if WarehouseShipmentLine_PT."Source Type" = Database::"Sales Line" then
            SalesHeader_LT.Get(WarehouseShipmentLine_PT."Source Subtype", WarehouseShipmentLine_PT."Source No.");
        exit(SalesHeader_LT."Transfer Customer");
    end;
}

