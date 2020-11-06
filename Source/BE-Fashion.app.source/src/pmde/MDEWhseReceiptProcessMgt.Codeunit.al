/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407667 "MDE Whse. Receipt Process Mgt."
{

    trigger OnRun()
    begin
    end;

    procedure InitMDEProcessForReceipt(var MDEProcess_PT: Record "MDE Process")
    begin
        //Steuerung TEMP extern
        MDEProcess_PT.Type := MDEProcess_PT.Type::"Scan Whse. Receipt";
        MDEProcess_PT.Quantity := GetInitQuantity;
    end;


    procedure ShowWhsereceiptStatistic(var MDEProcess_PTT: Record "MDE Process" temporary)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "Scan Check Mgt.";
        ScanCheckHeader_LT: Record "Scan Check Header";
        ScanCheckLine_LT: Record "Scan Check Line";
        MDEWhseRecScanStat_LP: Page "MDE Whse. Rec. Scan Stat.";
    begin
        if not WarehouseReceiptHeader_LT.Get(MDEProcess_PTT."Whse. Receipt No.") then
            exit;
        ScanCheckHeader_LT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_LT, false));
        Clear(ScanCheckLine_LT);
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_LT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        MDEWhseRecScanStat_LP.SetTableView(ScanCheckLine_LT);
        //PAGE.RUNMODAL(0,ScanCheckLine_LT);
        MDEWhseRecScanStat_LP.RunModal;
    end;

    local procedure GetInitQuantity(): Decimal
    begin
        exit(1);
        //Durch Einrichtung Steuerbar?
        /*
        IF NOT KeyDataMgtDS_LC.IsBeternaUser THEN BEGIN
          EXIT(0);
        END ELSE BEGIN
          EXIT(1);
        END;
        */

    end;

    procedure GetWhseReceiptCaption(): Text
    var
        WhseRecTxt: Label 'Whse. Receipt';
    begin
        exit(WhseRecTxt);
    end;
}

