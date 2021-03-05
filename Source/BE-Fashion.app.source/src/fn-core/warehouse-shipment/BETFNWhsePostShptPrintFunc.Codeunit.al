/// <summary>
/// [warehouse-shipment]
/// Modules: 
/// </summary>
codeunit 5138661 "BET FN WhsePostShpt Print Func"
{

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure WhsePostShipmentPrint_FN(WhseShptLine_PT: Record "Warehouse Shipment Line"; HideDialog_P: Boolean; Invoice_P: Boolean; var IsPosted_P: Boolean)
    var
        WhsePostShipYesNoFun_LC: Codeunit "BET FN WhsePostShpt YesNo Func";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        Selection: Integer;
        Invoice: Boolean;
        CreateInvoice_L: Boolean;
        ShipShipAndCreateInvoiceLbl: Label '&Ship,,Ship and &Create Invoice';
        ShipLbl: Label '&Ship,,';
    begin
        // beterna SKe 16.05.2019
        // Warenausgang buchen und drucken. Ersetzt COD5765 Whse.-Post Shipment + Print
        IsPosted_P := true;
        if WhseShptLine_PT.Find() then begin
            if not HideDialog_P then begin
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
        end;
        // FN Warenausgangsbuchung
        WhsePostShipmentFN_LC.BETFNSetCreateInvoice(CreateInvoice_L);
        WhsePostShipmentFN_LC.SetPostingSettings(Invoice);
        WhsePostShipmentFN_LC.SetPrint(true);
        WhsePostShipmentFN_LC.Run(WhseShptLine_PT);
        WhsePostShipmentFN_LC.GetResultMessage();
        Clear(WhsePostShipmentFN_LC);

    end;
}

