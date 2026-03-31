/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232561 "BET FN Sales Shipment Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "Posted Whse. Shipment Line" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = ri,
                      tabledata "Sales Shipment Header" = r;

    /// <summary>
    /// PostedWhseShpmtShown_FN.
    /// </summary>
    /// <param name="PostedWhseShpmtLine_PT">Record "Posted Whse. Shipment Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure PostedWhseShpmtShown_FN(PostedWhseShpmtLine_PT: Record "Posted Whse. Shipment Line"; SalesLine_PT: Record "Sales Line"): Boolean
    var
        PostedWhseShpmtLine_LT: Record "Posted Whse. Shipment Line";
        SalesLine_LT: Record "Sales Line";
        LastDocNo_L: Code[20];
    begin
        // Übernommen aus TAB111
        PostedWhseShpmtLine_LT.Reset();
        PostedWhseShpmtLine_LT.SetRange("No.", PostedWhseShpmtLine_PT."No.");
        PostedWhseShpmtLine_LT.SetRange("Posted Source Document", PostedWhseShpmtLine_PT."Posted Source Document");
        if not PostedWhseShpmtLine_LT.IsEmpty() then begin
            PostedWhseShpmtLine_LT.SetFilter("Posted Source No.", '<>%1', PostedWhseShpmtLine_PT."Posted Source No.");
            if not PostedWhseShpmtLine_LT.IsEmpty() then begin
                PostedWhseShpmtLine_LT.SetRange("Posted Source No.");
                PostedWhseShpmtLine_LT.FindFirst();
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                SalesLine_LT.SetRange("Shipment No.", PostedWhseShpmtLine_LT."Posted Source No.");
                if not SalesLine_LT.IsEmpty() then
                    exit(true);
            end else begin
                LastDocNo_L := '';
                PostedWhseShpmtLine_LT.SetRange("Posted Source No.");
                PostedWhseShpmtLine_LT.Find('-');
                repeat
                    if LastDocNo_L <> PostedWhseShpmtLine_LT."Posted Source No." then begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                        SalesLine_LT.SetRange("Shipment No.", PostedWhseShpmtLine_LT."Posted Source No.");
                        if not SalesLine_LT.IsEmpty() then
                            exit(true);
                        LastDocNo_L := PostedWhseShpmtLine_LT."Posted Source No.";
                    end;
                until PostedWhseShpmtLine_LT.Next() = 0;
            end;
        end;
    end;

    /// <summary>
    /// FillFNFieldsInSalesLineFromSalesShipmentLine.
    /// </summary>
    /// <param name="SalesShipmentLine_PT">Record "Sales Shipment Line".</param>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="SalesOrderLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsInSalesLineFromSalesShipmentLine(SalesShipmentLine_PT: Record "Sales Shipment Line"; var SalesLine_PT: Record "Sales Line"; SalesOrderLine_PT: Record "Sales Line")
    var
        SalesInvHeader: Record "Sales Header";
    begin
        SalesLine_PT."BET FN Posted Whse Shpt No" := SalesShipmentLine_PT."BET FN Posted Whse Shpt No";
        SalesLine_PT."BET FN Posted Whse Shpt Ln No" := SalesShipmentLine_PT."BET FN Posted Whse Shpt Ln No";

        SalesInvHeader.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        SalesLine_PT."BET FN Status" := SalesInvHeader.Status;
    end;

    /// <summary>
    /// InsertDescriptionLineWithShipmentNo.
    /// </summary>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="TempSalesLine">Record "Sales Line".</param>
    /// <param name="SalesInvHeader">VAR Record "Sales Header".</param>
    /// <param name="NextLineNo">VAR Integer.</param>
    procedure InsertDescriptionLineWithShipmentNo(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer)
    var
        PostedWhseShpmtLine_LT: Record "Posted Whse. Shipment Line";
        SalesShipmentLineFunctions_LC: Codeunit "BET FN Sales Shipment Ln Funcs";
        TranslationHelper: Codeunit "Translation Helper";
        IsHandled: Boolean;
        PostedWhseShipmentNoTxt: Label 'Whse. Shipment No. %1 (%2):', Comment = '%1, %2';
        ShipmentNoTxt: Label 'Shipment No. %1 (%2):', Comment = '%1, %2';
    begin
        // Insert Description Line With Shipment No./ Whse. Shipment No. to invoice.
        PostedWhseShpmtLine_LT.Reset();
        PostedWhseShpmtLine_LT.SetCurrentKey("Posted Source No.", "Posting Date");
        PostedWhseShpmtLine_LT.SetRange("Posted Source No.", SalesShipmentLine."Document No.");
        PostedWhseShpmtLine_LT.SetRange("Posted Source Document", PostedWhseShpmtLine_LT."Posted Source Document"::"Posted Shipment");
        if PostedWhseShpmtLine_LT.FindFirst() then begin
            if not SalesShipmentLineFunctions_LC.PostedWhseShpmtShown_FN(PostedWhseShpmtLine_LT, TempSalesLine) then begin
                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";
                TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
                IsHandled := false;
                OnInsertInvLineFromWhseShptLineOnBeforeInsertDescriptionLine_FN(SalesLine, PostedWhseShpmtLine_LT, IsHandled);
                if not IsHandled then
                    SalesLine.Description := StrSubstNo(PostedWhseShipmentNoTxt, PostedWhseShpmtLine_LT."No.", PostedWhseShpmtLine_LT."Posting Date");
                TranslationHelper.RestoreGlobalLanguage();
                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;
            end
        end else begin
            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");

            IsHandled := false;
            OnInsertInvLineFromShptLineOnBeforeInsertDescriptionLine_FN(SalesLine, SalesShipmentLine, IsHandled);
            if not IsHandled then
                SalesLine.Description := StrSubstNo(ShipmentNoTxt, SalesShipmentLine."Document No.", SalesShipmentLine."Posting Date");

            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;
        end;
    end;

    /// <summary>
    /// InsertDescriptionLineWithExternalDocNo.
    /// </summary>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="TempSalesLine">Record "Sales Line".</param>
    /// <param name="SalesInvHeader">VAR Record "Sales Header".</param>
    /// <param name="NextLineNo">VAR Integer.</param>
    procedure InsertDescriptionLineWithExternalDocNo(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer)
    var
        SalesHeaderOrder_LT: Record "Sales Header";
        TranslationHelper: Codeunit "Translation Helper";
        ExternalDocNoTxt: Label 'External Doc.No. %1.', Comment = '%1';
    begin
        // Insert Description line With External Document No. from Sales Order
        if SalesHeaderOrder_LT.Get(SalesHeaderOrder_LT."Document Type"::Order, SalesShipmentLine."Order No.") and
               (SalesHeaderOrder_LT."External Document No." <> '')
            then begin
            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
            SalesLine.Description := CopyStr(StrSubstNo(ExternalDocNoTxt, SalesHeaderOrder_LT."External Document No."), 1, MaxStrLen(SalesLine.Description));
            TranslationHelper.RestoreGlobalLanguage();
            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;
        end;
    end;

    /// <summary>
    /// InsertDescriptionLineWithOrderNo.
    /// </summary>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="TempSalesLine">Record "Sales Line".</param>
    /// <param name="SalesInvHeader">VAR Record "Sales Header".</param>
    /// <param name="NextLineNo">VAR Integer.</param>
    procedure InsertDescriptionLineWithOrderNo(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer)
    var
        SalesHeaderOrder_LT: Record "Sales Header";
        TranslationHelper: Codeunit "Translation Helper";
        OrderTxt: Label 'Order No. %1 (%2):', Comment = '%1 %2';
        IsHandled: Boolean;
    begin
        // Insert Description line With Order No. from Sales Order
        IsHandled := false;
        OnInsertInvLineFromWhseShptLineOnBeforeInsertDescriptionLineWithOrderNo_FN(SalesShipmentLine, SalesLine, SalesInvHeader, NextLineNo, IsHandled);
        if IsHandled then
            exit;

        if SalesHeaderOrder_LT.Get(SalesHeaderOrder_LT."Document Type"::Order, SalesShipmentLine."Order No.") then begin
            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
            SalesLine.Description := CopyStr(StrSubstNo(OrderTxt, SalesHeaderOrder_LT."No.", SalesHeaderOrder_LT."Order Date"), 1, MaxStrLen(SalesLine.Description));
            TranslationHelper.RestoreGlobalLanguage();
            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;
        end;
    end;

    /// <summary>
    /// InsertDescriptionLineWithShipToAddr.
    /// </summary>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="TempSalesLine">Record "Sales Line".</param>
    /// <param name="SalesInvHeader">VAR Record "Sales Header".</param>
    /// <param name="NextLineNo">VAR Integer.</param>
    procedure InsertDescriptionLineWithShipToAddr(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer)
    var
        SalesShpmtHeader_LT: Record "Sales Shipment Header";
        TranslationHelper: Codeunit "Translation Helper";
        ShippedToTxt: Label 'Shipped to', MaxLength = 100;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeInsertDescriptionLineWithShipToAddr(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo, IsHandled);
        if IsHandled then
            exit;

        // Insert Description line with Ship-to infos
        SalesShpmtHeader_LT.Get(SalesShipmentLine."Document No.");
        if (SalesShpmtHeader_LT."Ship-to Name" <> SalesInvHeader."Ship-to Name") or
           (SalesShpmtHeader_LT."Ship-to Name 2" <> SalesInvHeader."Ship-to Name 2") or
           (SalesShpmtHeader_LT."Ship-to Address" <> SalesInvHeader."Ship-to Address") or
           (SalesShpmtHeader_LT."Ship-to Address 2" <> SalesInvHeader."Ship-to Address 2") or
           (SalesShpmtHeader_LT."Ship-to City" <> SalesInvHeader."Ship-to City") or
           (SalesShpmtHeader_LT."Ship-to Post Code" <> SalesInvHeader."Ship-to Post Code") or
           (SalesShpmtHeader_LT."Ship-to County" <> SalesInvHeader."Ship-to County") or
           (SalesShpmtHeader_LT."Ship-to Country/Region Code" <> SalesInvHeader."Ship-to Country/Region Code")
        then begin
            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
            SalesLine.Description := ShippedToTxt;
            TranslationHelper.RestoreGlobalLanguage();
            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;

            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            SalesLine.Description := CopyStr(SalesShpmtHeader_LT."Ship-to Name", 1, MaxStrLen(SalesLine.Description));
            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;

            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            SalesLine.Description := CopyStr(SalesShpmtHeader_LT."Ship-to Address", 1, MaxStrLen(SalesLine.Description));
            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;

            SalesLine.Init();
            SalesLine."Line No." := NextLineNo;
            SalesLine."Document Type" := TempSalesLine."Document Type";
            SalesLine."Document No." := TempSalesLine."Document No.";
            SalesLine.Description := CopyStr(SalesShpmtHeader_LT."Ship-to Post Code" +
              '  ' + SalesShpmtHeader_LT."Ship-to City", 1, MaxStrLen(SalesLine.Description));
            SalesLine.Insert();
            NextLineNo := NextLineNo + 10000;
        end;
    end;

    internal procedure InsertDescriptionLineForAllDocs(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer)
    var
        IsHandled: Boolean;
    begin
        OnBeforeInsertDescriptionLineForAllDocs(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo, IsHandled);
        if IsHandled then
            exit;
        // [cronus-object-functions] Insert Description Line With Shipment No./ Whse. Shipment No. to invoice.        
        InsertDescriptionLineWithShipmentNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // [cronus-object-functions] Insert Description line With External Document No. from Sales Order.
        InsertDescriptionLineWithExternalDocNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // [cronus-object-functions] Insert Description line with Ship-to infos.
        InsertDescriptionLineWithShipToAddr(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // [cronus-object-functions] Insert Description Line With Order No. to invoice.
        InsertDescriptionLineWithOrderNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertInvLineFromShptLineOnBeforeInsertDescriptionLine_FN(var SalesLine: Record "Sales Line"; SalesShipmentLine: Record "Sales Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertInvLineFromWhseShptLineOnBeforeInsertDescriptionLine_FN(var SalesLine: Record "Sales Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertInvLineFromWhseShptLineOnBeforeInsertDescriptionLineWithOrderNo_FN(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDescriptionLineForAllDocs(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDescriptionLineWithShipToAddr(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;
}

