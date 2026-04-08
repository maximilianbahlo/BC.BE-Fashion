/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079442 "BET FN Regd WhseActivReq Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
                      tabledata "BET FN Regd Whse Activ Rqst" = ri,
                      tabledata "BET FN Warehouse Activity Rqst" = r,
                      tabledata "Registered Invt. Movement Hdr." = r,
                      tabledata "Registered Invt. Movement Line" = r,
                      tabledata "Registered Whse. Activity Line" = r,
                      tabledata "Registered Whse. Activity Hdr." = r;

    /// <summary>
    /// InsertRegistWhseActivityRequest.
    /// </summary>
    /// <param name="WhseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    procedure InsertRegistWhseActivityRequest(var WhseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        RegistWhseActivityRequest_LT: Record "BET FN Regd Whse Activ Rqst";
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
    begin
        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WhseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WhseActivityHeader_PT."No.");
        if WarehouseActivityRequest_LT.FindSet(false) then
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
    /// <summary>
    /// OnBeforeCreateRegActivHeader.
    /// </summary>
    /// <param name="WhseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    /// <param name="RegisteredWhseActivityHdr_PT">VAR Record "Registered Whse. Activity Hdr.".</param>
    /// <param name="RegisteredInvtMovementHdr_PT">VAR Record "Registered Invt. Movement Hdr.".</param>
    procedure OnBeforeCreateRegActivHeader(var WhseActivityHeader_PT: Record "Warehouse Activity Header"; var IsHandled_P: Boolean; var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr."; var RegisteredInvtMovementHdr_PT: Record "Registered Invt. Movement Hdr.")
    begin
        ExistsRegisteredDocument(WhseActivityHeader_PT, IsHandled_P, RegisteredWhseActivityHdr_PT, RegisteredInvtMovementHdr_PT);
    end;

    /// <summary>
    /// OnAfterInitRegActLine.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="RegisteredWhseActivityLine_PT">VAR Record "Registered Whse. Activity Line".</param>
    procedure OnAfterInitRegActLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var RegisteredWhseActivityLine_PT: Record "Registered Whse. Activity Line")
    begin
        FindLastRegisteredActLine(RegisteredWhseActivityLine_PT);
    end;

    /// <summary>
    /// OnAfterInitRegInvtMovementLine.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="RegisteredInvtMovementLine_PT">VAR Record "Registered Invt. Movement Line".</param>
    procedure OnAfterInitRegInvtMovementLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var RegisteredInvtMovementLine_PT: Record "Registered Invt. Movement Line")
    begin
        FindLastRegisteredInvtMovementLine(RegisteredInvtMovementLine_PT);
    end;

    /// <summary>
    /// OnBeforeCheckLines.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    procedure OnBeforeCheckLines(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    begin
        SetRegisteringNoFromLast(WarehouseActivityHeader_PT);
    end;

    local procedure ExistsRegisteredDocument(var WhseActivityHeader_PT: Record "Warehouse Activity Header"; var IsHandled_P: Boolean; var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr."; var RegisteredInvtMovementHdr_PT: Record "Registered Invt. Movement Hdr.")
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        InsertNewHeader_L: Boolean;
    begin
        if BETFNBEWarehouseSetup.Get() then
            if BETFNBEWarehouseSetup."Skip SumWhseRegDocument" then
                exit;
        //für einen Komm Beleg nur einen registrierten Beleg generieren!
        //Wenn für den Komm Beleg bereits ein registrierter Beleg existiert, dann auf isHandled = ja stellen, dann wird keiner mehr erstellt
        if WhseActivityHeader_PT.Type = WhseActivityHeader_PT.Type::"Invt. Movement" then begin
            Clear(InsertNewHeader_L);
            if RegisteredInvtMovementHdr_PT.Get(WhseActivityHeader_PT."Last Registering No.") then
                RegisteredInvtMovementHdr_PT.TestField("Invt. Movement No.", WhseActivityHeader_PT."No.")
            else
                InsertNewHeader_L := true;

        end else begin
            Clear(InsertNewHeader_L);
            if RegisteredWhseActivityHdr_PT.Get(WhseActivityHeader_PT.Type, WhseActivityHeader_PT."Last Registering No.") then
                RegisteredWhseActivityHdr_PT.TestField("Whse. Activity No.", WhseActivityHeader_PT."No.")
            else
                InsertNewHeader_L := true;
        end;

        IsHandled_P := not InsertNewHeader_L;
    end;

    local procedure FindLastRegisteredActLine(var RegisteredWhseActivityLine_PT: Record "Registered Whse. Activity Line")
    var
        RegisteredWhseActivityLine_LT: Record "Registered Whse. Activity Line";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        LineNo_L: Integer;
    begin
        if BETFNBEWarehouseSetup.Get() then
            if BETFNBEWarehouseSetup."Skip SumWhseRegDocument" then
                exit;

        LineNo_L := 10000;
        RegisteredWhseActivityLine_LT.Reset();
        RegisteredWhseActivityLine_LT.SetRange("Activity Type", RegisteredWhseActivityLine_PT."Activity Type");
        RegisteredWhseActivityLine_LT.SetRange("No.", RegisteredWhseActivityLine_PT."No.");
        if RegisteredWhseActivityLine_LT.FindLast() then
            LineNo_L := LineNo_L + RegisteredWhseActivityLine_LT."Line No.";

        RegisteredWhseActivityLine_PT."Line No." := LineNo_L;
    end;

    local procedure FindLastRegisteredInvtMovementLine(var RegisteredInvtMovementLine_PT: Record "Registered Invt. Movement Line")
    var
        RegisteredInvtMovementLine_LT: Record "Registered Invt. Movement Line";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        LineNo_L: Integer;
    begin
        if BETFNBEWarehouseSetup.Get() then
            if BETFNBEWarehouseSetup."Skip SumWhseRegDocument" then
                exit;
        LineNo_L := 10000;
        RegisteredInvtMovementLine_LT.Reset();
        RegisteredInvtMovementLine_LT.SetRange("No.", RegisteredInvtMovementLine_PT."No.");
        if RegisteredInvtMovementLine_LT.FindLast() then
            LineNo_L := LineNo_L + RegisteredInvtMovementLine_LT."Line No.";

        RegisteredInvtMovementLine_PT."Line No." := LineNo_L;
    end;

    local procedure SetRegisteringNoFromLast(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        if BETFNBEWarehouseSetup.Get() then
            if BETFNBEWarehouseSetup."Skip SumWhseRegDocument" then
                exit;
        if WarehouseActivityHeader."Last Registering No." <> '' then
            WarehouseActivityHeader."Registering No." := WarehouseActivityHeader."Last Registering No.";
    end;
    #endregion [pmde]
}

