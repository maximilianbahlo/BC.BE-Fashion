/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407667 "BET FN MDE Whse Rcpt Procs Mgt"
{

    trigger OnRun()
    begin
    end;

    procedure InitMDEProcessForReceipt(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        //Steuerung TEMP extern
        MDEProcess_PT.Type := MDEProcess_PT.Type::"Scan Whse. Receipt";
        MDEProcess_PT.Quantity := GetInitQuantity();
    end;


    procedure ShowWhsereceiptStatistic(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        MDEWhseRecScanStat_LP: Page "BET FN MDE Whse Rec Scan Stat";
    begin
        if not WarehouseReceiptHeader_LT.Get(MDEProcess_PTT."Whse. Receipt No.") then
            exit;
        ScanCheckHeader_LT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_LT, false));
        Clear(ScanCheckLine_LT);
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_LT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        MDEWhseRecScanStat_LP.SetTableView(ScanCheckLine_LT);
        //Page.RunModal(0,ScanCheckLine_LT);
        MDEWhseRecScanStat_LP.RunModal();
    end;

    local procedure GetInitQuantity(): Decimal
    begin
        exit(1);
        //Durch Einrichtung Steuerbar?
        /*
        if not KeyDataMgtDS_LC.IsBeternaUser then begin
          Exit(0);
        end else begin
          Exit(1);
        end;
        */

    end;

    procedure GetWhseReceiptCaption(): Text
    var
        WhseRecTxt: Label 'Whse. Receipt';
    begin
        exit(WhseRecTxt);
    end;
}

