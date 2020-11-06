/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138725 "Warehouse Activity Header Func"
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
                    WarehouseActivityHeader_PT.FieldNo("Process Type"):
                        WarehouseActivityLine_LT."Process Type" := WarehouseActivityHeader_PT."Process Type";
                end;
                WarehouseActivityLine_LT.Modify();
            until WarehouseActivityLine_LT.Next() = 0;
        // ...Fashion WHS
    end;
}

