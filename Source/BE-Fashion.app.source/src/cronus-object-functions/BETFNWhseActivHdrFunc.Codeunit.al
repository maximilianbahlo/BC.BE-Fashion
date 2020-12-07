/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138725 "BET FN Whse Activ Hdr Func"
{
    // beterna CLI 01.08.19 Objekt angelegt, Code-Isolierung: FN-Funktionen aus TAB5766 "Warehouse Activity Header" ausgelagert:
    //                                             - UpdateLines_FN


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure UpdateLines_FN(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; FieldNo_P: Integer)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        // beterna CLI 01.08.19 aus TAB5766 Warehouse Activity Header
        // Fashion WHS...
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        if WarehouseActivityLine_LT.FindSet(true, false) then
            repeat
                case FieldNo_P of
                    WarehouseActivityHeader_PT.FieldNo("BET FN Process Type"):
                        WarehouseActivityLine_LT."BET FN Process Type" := WarehouseActivityHeader_PT."BET FN Process Type";
                end;
                WarehouseActivityLine_LT.Modify();
            until WarehouseActivityLine_LT.Next() = 0;
        // ...Fashion WHS
    end;
}

