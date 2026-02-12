/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407667 "BET FN MDE Whse Rcpt Procs Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Scan Check Header" = r,
                      tabledata "BET FN Scan Check Line" = r,
                      tabledata "Warehouse Receipt Header" = r;

    /// <summary>
    /// InitMDEProcessForReceipt.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure InitMDEProcessForReceipt(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        //Steuerung TEMP extern
        MDEProcess_PT."Process Type" := MDEProcess_PT."Process Type"::"Scan Whse. Receipt";
        MDEProcess_PT.Quantity := GetInitQuantity();
    end;


    /// <summary>
    /// ShowWhsereceiptStatistic.
    /// </summary>
    /// <param name="MDEProcess_PTT">Temporary VAR Record "BET FN MDE Process".</param>
    procedure ShowWhsereceiptStatistic(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        MDEWhseRecScanStat_LP: Page "BET FN MDE Whse Rec Scan Stat";
    begin
        if not WarehouseReceiptHeader_LT.Get(MDEProcess_PTT."Whse. Receipt No.") then
            exit;
        ScanCheckHeader_LT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_LT, false));
        Clear(ScanCheckLine_LT);
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_LT."Document No.");
        ScanCheckLine_LT.SetRange("Scan Line Type", ScanCheckLine_LT."Scan Line Type"::SKU);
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
          exit(0);
        end else begin
          exit(1);
        end;
        */

    end;

    /// <summary>
    /// GetWhseReceiptCaption.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetWhseReceiptCaption(): Text
    var
        WhseRecTxt: Label 'Whse. Receipt';
    begin
        exit(WhseRecTxt);
    end;
}

