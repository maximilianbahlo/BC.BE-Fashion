/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079442 "BET FN Regd WhseActivReq Funcs"
{
    // beterna CLI 26.04.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7307 ausgelagert

    // [pmde]

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure InsertRegistWhseActivityRequest(var WhseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
        RegistWhseActivityRequest_LT: Record "BET FN Regd Whse Activ Rqst";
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

    #region [pmde]
    procedure OnBeforeCreateRegActivHeader(var WhseActivityHeader_PT: Record "Warehouse Activity Header"; var IsHandled_P: Boolean; var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr."; var RegisteredInvtMovementHdr_PT: Record "Registered Invt. Movement Hdr.")
    begin
        // beterna SFI 16.04.20
        ExistsRegisteredDocument(WhseActivityHeader_PT, IsHandled_P, RegisteredWhseActivityHdr_PT, RegisteredInvtMovementHdr_PT);
    end;

    procedure OnAfterInitRegActLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var RegisteredWhseActivityLine_PT: Record "Registered Whse. Activity Line")
    begin
        // beterna SFI 16.04.20
        FindLastRegisteredActLine(WarehouseActivityLine_PT, RegisteredWhseActivityLine_PT);
    end;

    procedure OnAfterInitRegInvtMovementLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var RegisteredInvtMovementLine_PT: Record "Registered Invt. Movement Line")
    begin
        // beterna SFI 16.04.20
        FindLastRegisteredInvtMovementLine(WarehouseActivityLine_PT, RegisteredInvtMovementLine_PT);
    end;

    procedure OnBeforeCheckLines(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        RegWhseActReqFunctions_LC: Codeunit "BET FN Regd WhseActivReq Funcs";
    begin
        // beterna SFI 16.04.20
        SetRegisteringNoFromLast(WarehouseActivityHeader_PT);
    end;

    local procedure ExistsRegisteredDocument(var WhseActivityHeader_PT: Record "Warehouse Activity Header"; var IsHandled_P: Boolean; var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr."; var RegisteredInvtMovementHdr_PT: Record "Registered Invt. Movement Hdr.")
    var
        InsertNewHeader_L: Boolean;
    begin
        //für einen Komm Beleg nur einen registrierten Beleg generieren!
        //Wenn für den Komm Beleg bereits ein registrierter Beleg existiert, dann auf isHandled = ja stellen, dann wird keiner mehr erstellt
        if WhseActivityHeader_PT.Type = WhseActivityHeader_PT.Type::"Invt. Movement" then begin
            Clear(InsertNewHeader_L);
            if RegisteredInvtMovementHdr_PT.Get(WhseActivityHeader_PT."Last Registering No.") then begin
                RegisteredInvtMovementHdr_PT.TestField("Invt. Movement No.", WhseActivityHeader_PT."No.");
            end else begin
                InsertNewHeader_L := true;
            end;

        end else begin
            Clear(InsertNewHeader_L);
            if RegisteredWhseActivityHdr_PT.Get(WhseActivityHeader_PT.Type, WhseActivityHeader_PT."Last Registering No.") then begin
                RegisteredWhseActivityHdr_PT.TestField("Whse. Activity No.", WhseActivityHeader_PT."No.");
            end else begin
                InsertNewHeader_L := true;
            end;
        end;

        IsHandled_P := not InsertNewHeader_L;
    end;

    local procedure FindLastRegisteredActLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var RegisteredWhseActivityLine_PT: Record "Registered Whse. Activity Line")
    var
        RegisteredWhseActivityLine_LT: Record "Registered Whse. Activity Line";
        LineNo_L: Integer;
    begin
        LineNo_L := 10000;
        RegisteredWhseActivityLine_LT.Reset();
        RegisteredWhseActivityLine_LT.SetRange("No.", RegisteredWhseActivityLine_PT."No.");
        if RegisteredWhseActivityLine_LT.FindLast() then
            LineNo_L := LineNo_L + RegisteredWhseActivityLine_LT."Line No.";

        RegisteredWhseActivityLine_PT."Line No." := LineNo_L;
    end;

    local procedure FindLastRegisteredInvtMovementLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var RegisteredInvtMovementLine_PT: Record "Registered Invt. Movement Line")
    var
        RegisteredInvtMovementLine_LT: Record "Registered Invt. Movement Line";
        LineNo_L: Integer;
    begin
        LineNo_L := 10000;
        RegisteredInvtMovementLine_LT.Reset();
        RegisteredInvtMovementLine_LT.SetRange("No.", RegisteredInvtMovementLine_PT."No.");
        if RegisteredInvtMovementLine_LT.FindLast() then
            LineNo_L := LineNo_L + RegisteredInvtMovementLine_LT."Line No.";

        RegisteredInvtMovementLine_PT."Line No." := LineNo_L;
    end;

    local procedure SetRegisteringNoFromLast(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    begin
        // beterna SFI 16.04.20
        if WarehouseActivityHeader."Last Registering No." <> '' then
            WarehouseActivityHeader."Registering No." := WarehouseActivityHeader."Last Registering No.";
    end;
    #endregion [pmde]
}

