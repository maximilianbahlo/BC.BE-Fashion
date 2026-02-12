/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5079221 "BET FN Whse Crt Src Doc Advc"
{
    Access = Public;
    Permissions = tabledata "Item" = r,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Warehouse Receipt Line" = ri;


    /// <summary>
    /// Create a warehouse receipt line with values from an advice line.
    /// </summary>
    /// <param name="WhseReceiptHeader">target</param>
    /// <param name="AdviceLine">source</param>
    procedure AdviceLine2ReceiptLine_FN(WhseReceiptHeader: Record "Warehouse Receipt Header"; AdviceLine: Record "BET FN Advice Line")
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchLineBuffer_LT: Record "Purchase Line";
        WhseReceiptLine: Record "Warehouse Receipt Line";
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeAdviceLine2ReceiptLine(WhseReceiptHeader, AdviceLine, IsHandled);
        if IsHandled then
            exit;

        WhseReceiptLine.Reset();
        WhseReceiptLine."No." := WhseReceiptHeader."No.";
        WhseReceiptLine.SetRange(WhseReceiptLine."No.", WhseReceiptLine."No.");
        WhseReceiptLine.ReadIsolation := WhseReceiptLine.ReadIsolation::UpdLock;
        if WhseReceiptLine.FindLast() then;

        WhseReceiptLine.Init();
        WhseReceiptLine."Line No." := WhseReceiptLine."Line No." + 10000;
        WhseReceiptLine."Source Type" := Database::"BET FN Advice Line";
        WhseReceiptLine."Source Subtype" := 0;
        WhseReceiptLine."Source No." := AdviceLine."Document No.";
        WhseReceiptLine."Source Line No." := AdviceLine."Line No.";
        WhseReceiptLine."Source Document" := WhseReceiptLine."Source Document"::"BET FN Advice";
        WhseReceiptLine."Location Code" := AdviceLine."Location Code";
        WhseReceiptLine.Validate(WhseReceiptLine."Item No.", AdviceLine."Item No.");
        WhseReceiptLine.Validate(WhseReceiptLine."Variant Code", AdviceLine."Variant Code");
        WhseReceiptLine."BET FN GTIN Code" := AdviceLine."GTIN Code";

        PostedWhseReceiptLine_LT.Get(AdviceLine."Posted Whse. Receipt No.", AdviceLine."Posted Whse. Receipt Line No.");
        WhseReceiptLine."Unit of Measure Code" := PostedWhseReceiptLine_LT."Unit of Measure Code";
        WhseReceiptLine."Qty. per Unit of Measure" := PostedWhseReceiptLine_LT."Qty. per Unit of Measure";
        WhseReceiptLine.Description := PostedWhseReceiptLine_LT.Description;
        WhseReceiptLine."Description 2" := PostedWhseReceiptLine_LT."Description 2";
        WhseReceiptLine.Validate(WhseReceiptLine."Qty. Received", Abs(AdviceLine."Quantity Received Total"));
        WhseReceiptLine."Due Date" := AdviceLine."Expected Receipt Date";
        WhseReceiptLine.Validate(WhseReceiptLine.Quantity, Abs(AdviceLine.Quantity));
        WhseReceiptLine."Starting Date" := AdviceLine."Expected Receipt Date";
        WhseReceiptLine."Bin Code" := PostedWhseReceiptLine_LT."Bin Code";

        SetQtysOnRcptLine(WhseReceiptLine, Abs(AdviceLine.Quantity), Abs(AdviceLine."Quantity (Base)"));
        PurchLineBuffer_LT."Direct Unit Cost" := PostedWhseReceiptLine_LT."BET FN Direct Unit Cost";
        PurchLineBuffer_LT."Line Discount %" := PostedWhseReceiptLine_LT."BET FN Line Discount Pctg";
        PurchLineBuffer_LT.Quantity := AdviceLine.Quantity;
        PurchLineBuffer_LT.Amount := PostedWhseReceiptLine_LT."BET FN Amount";
        PurchLineBuffer_LT."BET FN Amount LCY" := PostedWhseReceiptLine_LT."BET FN Amount LCY";
        PurchLineBuffer_LT."Currency Code" := PostedWhseReceiptLine_LT."BET FN Currency Code";

        WhseRcptLineFunctions_LC.FillWhseRcptLineFields_FN(WhseReceiptLine, PurchLineBuffer_LT);
        WhseReceiptLine."BET FN Order No" := AdviceLine."Source No.";
        WhseReceiptLine."BET FN Order Line No" := AdviceLine."Source Line No.";


        IsHandled := false;
        OnAdviceLine2ReceiptLineBeforeUpdateReceiptLine2(WhseReceiptLine, WhseReceiptHeader, AdviceLine, IsHandled);
        if not IsHandled then
#pragma warning disable AL0432
            OnAdviceLine2ReceiptLineBeforeUpdateReceiptLine(WhseReceiptLine, WhseReceiptHeader, IsHandled);
#pragma warning restore AL0432
        if not IsHandled then
            UpdateReceiptLine(WhseReceiptLine, WhseReceiptHeader);
        CreateReceiptLine(WhseReceiptLine);

    end;

    /// <summary>
    /// Check if a warehouse receipt line can be created from an advice line.
    /// </summary>
    /// <param name="AdviceLine">source advice line</param>
    /// <returns>true if warehouse receipt line can be created</returns>
    procedure CheckIfAdviceLine2RecptLine_FN(AdviceLine: Record "BET FN Advice Line"): Boolean
    begin
        AdviceLine.CalcFields("Whse. Outstanding Qty. (Base)");
        if Abs(AdviceLine."Outstanding Quantity") <= Abs(AdviceLine."Whse. Outstanding Qty. (Base)") then
            exit;
        exit(true);
    end;

    /// <summary>
    /// Check if warehouse receipt line do exist for a given header.
    /// </summary>
    /// <param name="WhseReceiptHeader_PT">the header that will be checked.</param>
    /// <returns>true if lines are existing</returns>
    procedure CheckIfWhseRcptLinesExist(WhseReceiptHeader_PT: Record "Warehouse Receipt Header"): Boolean
    var
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
    begin
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetRange("No.", WhseReceiptHeader_PT."No.");
        exit(not WhseReceiptLine_LT.IsEmpty());
    end;

    /// <summary>
    /// Analog codeunit 5750 "Whse.-Create Source Document".
    /// </summary>
    /// <param name="WhseReceiptLine"></param>
    local procedure CreateReceiptLine(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        Item: Record Item;
    begin
        Item."No." := WhseReceiptLine."Item No.";
        Item.ItemSKUGet(Item, WhseReceiptLine."Location Code", WhseReceiptLine."Variant Code");
        WhseReceiptLine."Shelf No." := Item."Shelf No.";
        WhseReceiptLine.Status := WhseReceiptLine.GetLineStatus();
        OnBeforeWhseReceiptLineInsert(WhseReceiptLine);
        WhseReceiptLine.Insert();
        OnAfterWhseReceiptLineInsert(WhseReceiptLine);
    end;

    /// <summary>
    /// Analog codeunit 5750 "Whse.-Create Source Document".
    /// </summary>
    /// <param name="WhseReceiptLine"></param>
    /// <param name="WhseReceiptHeader"></param>
    local procedure UpdateReceiptLine(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateReceiptLine(WhseReceiptLine, WhseReceiptHeader, IsHandled);
        if IsHandled then
            exit;

        if WhseReceiptHeader."Zone Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Zone Code", WhseReceiptHeader."Zone Code");
        if WhseReceiptHeader."Bin Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Bin Code", WhseReceiptHeader."Bin Code");
        if WhseReceiptHeader."Cross-Dock Zone Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Cross-Dock Zone Code", WhseReceiptHeader."Cross-Dock Zone Code");
        if WhseReceiptHeader."Cross-Dock Bin Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Cross-Dock Bin Code", WhseReceiptHeader."Cross-Dock Bin Code");
    end;

    /// <summary>
    /// Analog codeunit 5750 "Whse.-Create Source Document".
    /// </summary>
    /// <param name="WarehouseReceiptLine"></param>
    /// <param name="Qty"></param>
    /// <param name="QtyBase"></param>
    local procedure SetQtysOnRcptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; Qty: Decimal; QtyBase: Decimal)
    begin
        WarehouseReceiptLine.Quantity := Qty;
        WarehouseReceiptLine."Qty. (Base)" := QtyBase;
        WarehouseReceiptLine.InitOutstandingQtys();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateReceiptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhseReceiptLineInsert(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterWhseReceiptLineInsert(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAdviceLine2ReceiptLine(WhseReceiptHeader: Record "Warehouse Receipt Header"; AdviceLine: Record "BET FN Advice Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAdviceLine2ReceiptLineBeforeUpdateReceiptLine2 instead', '26.3')]
    local procedure OnAdviceLine2ReceiptLineBeforeUpdateReceiptLine(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAdviceLine2ReceiptLineBeforeUpdateReceiptLine2(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; AdviceLine: Record "BET FN Advice Line"; var IsHandled: Boolean)
    begin
    end;
}
