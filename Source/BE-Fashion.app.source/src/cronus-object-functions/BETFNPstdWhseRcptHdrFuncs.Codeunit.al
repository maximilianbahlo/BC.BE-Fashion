/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232572 "BET FN Pstd WhseRcpt Hdr Funcs"
{
    // beterna KWE 27.08.2019 - angelegt
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure TestPostedWhseReceiptNos(WarehouseSetup_PT: Record "Warehouse Setup"; IsHandled_P: Boolean)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7318 "Posted Whse. Receipt Header" OnInsert().

        WarehouseSetup_PT.TestField("Posted Whse. Receipt Nos.");
        IsHandled_P := true;
    end;
}

