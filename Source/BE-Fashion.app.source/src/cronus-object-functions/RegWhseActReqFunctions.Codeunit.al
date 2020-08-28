codeunit 5079442 "Reg. Whse. Act. Req. Functions"
{
    // beterna CLI 26.04.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7307 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure InsertRegistWhseActivityRequest(var WhseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityRequest_LT: Record "Warehouse Activity Request";
        RegistWhseActivityRequest_LT: Record "Regist. Whse. Activity Request";
    begin
        // beterna CLI 26.04.19
        // Fashion BEDAV FL 14.04.16
        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WhseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WhseActivityHeader_PT."No.");
        if WarehouseActivityRequest_LT.FindSet(false, false) then
            repeat
                RegistWhseActivityRequest_LT.Init();
                RegistWhseActivityRequest_LT.TransferFields(WarehouseActivityRequest_LT);
                RegistWhseActivityRequest_LT."Activity Type" := WhseActivityHeader_PT.Type;
                RegistWhseActivityRequest_LT."No." := WhseActivityHeader_PT."Registering No.";
                RegistWhseActivityRequest_LT."Whse. Activity No." := WhseActivityHeader_PT."No.";
                RegistWhseActivityRequest_LT.Insert();
            until WarehouseActivityRequest_LT.Next() = 0;
    end;
}

