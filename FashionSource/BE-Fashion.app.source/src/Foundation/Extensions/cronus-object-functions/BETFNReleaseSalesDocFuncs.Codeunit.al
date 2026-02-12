/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138669 "BET FN Release Sales Doc Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BOM Component" = r,
                      tabledata "IC Partner" = r,
                      tabledata "Location" = r,
                      tabledata "Sales Header" = m,
                      tabledata "Sales Line" = rm,
                      tabledata "Item" = r,
                      tabledata "Warehouse Shipment Line" = rm;

    /// <summary>
    /// GeneralFNChecks.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure GeneralFNChecks(SalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // Allgemeine FN Prüfungen
        // Auftragsart (variabel)
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Use Order Type (Variable) Sal." then
                SalesHeader_PT.TestField("BET FN Order Type Variable");
        end;

        // Lagerortpflicht - es gibt keine generelle Lagerortpflicht in FN mehr
        // InventorySetup_LT.Get();
        // InventorySetup_LT.TestField("Location Mandatory",true);
    end;

    /// <summary>
    /// CheckExistsNotExplodeCombiItems_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure CheckExistsNotExplodeCombiItems_FN(var SalesHeader_PT: Record "Sales Header")
    var
        BOMComponent_LT: Record "BOM Component";
        SalesLine_LT: Record "Sales Line";
        Item: Record Item;
        IsHandled: Boolean;
        NoExplodingCombinationExistingErr: Label 'Not exploded combination tem %1 existing in sales order line %2.', Comment = '%1 %2';
    begin
        // Prüfung auf nicht aufgelöste Kombiartikel
        CheckExistsNotExplodeCombiItems(SalesHeader_PT, IsHandled);
        if IsHandled then
            exit;

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.FindSet() then
            repeat
                Item.Get(SalesLine_LT."No.");
                if not Item."BET FN Set Item" then
                    exit;
                BOMComponent_LT.Reset();
                BOMComponent_LT.SetRange("Parent Item No.", SalesLine_LT."No.");
                BOMComponent_LT.SetRange("BET FN Parent Variant Code", SalesLine_LT."Variant Code");
                if not BOMComponent_LT.IsEmpty() then
                    Error(NoExplodingCombinationExistingErr, SalesLine_LT."No.", SalesLine_LT."Line No.");
            until SalesLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CheckPriceExists_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure CheckPriceExists_FN(SalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
        NoXForDocumentNoErr: Label 'No %5 for Document No. %1 Line No. %2 (Customer %6, Item No. %3, Variant %4).', Comment = '%1 %2 %3 %4 %5 %6';
    begin
        OnBeforeCheckPriceExists_FN(SalesHeader_PT, IsHandled, SkipCheckReleaseRestrictions);
        if IsHandled then
            exit;
        // Prüfen ob alle Verkaufszeilen einen Verkaufspreis enthalten
        if SalesHeader_PT."BET FN Created From Commission" then
            exit;

        if not FashionSetup_LT.Get() then
            exit;
        if not FashionSetup_LT."Check Sales Doc. Unit Price" then
            exit;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No."); // CRONUS Key
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
        SalesLine_LT.SetFilter("Unit Price", '=%1', 0);
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.FindFirst();
            Error(NoXForDocumentNoErr, SalesLine_LT."Document No.",
                            SalesLine_LT."Line No.",
                            SalesLine_LT."No.",
                            SalesLine_LT."Variant Code",
                            SalesLine_LT.FieldCaption("Unit Price"),
                            SalesLine_LT."Bill-to Customer No.");
        end;
    end;

    /// <summary>
    /// UpdateWhseShipment_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure UpdateWhseShipment_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // WA-Zeilen aktualisieren
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            exit;

        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Source No.", "Source Line No.", "Source Subtype", "Source Type");
        WhseShpmtLine_LT.SetRange("Source Type", Database::"Sales Line");
        WhseShpmtLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        WhseShpmtLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if WhseShpmtLine_LT.FindSet(true) then
            repeat
                SalesLine_LT.Get(WhseShpmtLine_LT."Source Subtype", WhseShpmtLine_LT."Source No.", WhseShpmtLine_LT."Source Line No.");
                // WhseShpmtLine_LT.FillWhseShpmtLineFields_FN(WhseShpmtLine_LT,SalesLine_LT);
                WhseShptLineFunctions_LC.FillWhseShpmtLineFields_FN(WhseShpmtLine_LT, SalesLine_LT);
                WhseShpmtLine_LT.Modify();
            until WhseShpmtLine_LT.Next() = 0;

    end;

    /// <summary>
    /// SetStatusOnSalesLinesOnRelease.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="LinesWereModified_P">VAR Boolean.</param>
    procedure SetStatusOnSalesLinesOnRelease(SalesHeader_PT: Record "Sales Header"; var LinesWereModified_P: Boolean)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // Status auf Sales Lines setzen (Release)
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.ModifyAll("BET FN Status", SalesHeader_PT.Status);
        LinesWereModified_P := true;
    end;

    /// <summary>
    /// SetStatusOnSalesLinesOnReopen.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure SetStatusOnSalesLinesOnReopen(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // Status auf Sales Lines setzen (Reopen)
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.ModifyAll("BET FN Status", SalesHeader_PT.Status);
    end;

    /// <summary>
    /// SetICSourceCompanyInSalesDoc.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure SetICSourceCompanyInSalesDoc(var SalesHeader_PT: Record "Sales Header")
    var
        ICPartner_LT: Record "IC Partner";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // IC Source Company füllen
        if (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) and
               (SalesHeader_PT."Sell-to IC Partner Code" <> '') then begin
            ICPostingMgt_LC.GetICPartner(SalesHeader_PT."Sell-to IC Partner Code", ICPartner_LT);
            SalesHeader_PT."BET FN Intercompany Source Co" := CopyStr(ICPartner_LT."Inbox Details", 1, MaxStrLen(SalesHeader_PT."BET FN Intercompany Source Co"));
            SalesHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// CheckIfUnpostedPrepaymentExists.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure CheckIfUnpostedPrepaymentExists(SalesHeader_PT: Record "Sales Header")
    var
        Location_LT: Record Location;
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        UnpostedPrepaymentAmountsErr: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.', Comment = '%1 - Document Type; %2 - Document No.';
    begin
        // FN Prüfungen für Prepayment
        if SalesHeader_PT."Location Code" <> '' then begin
            Location_LT.Get(SalesHeader_PT."Location Code");
            if not Location_LT."Require Shipment" then
                if PrepaymentMgt.TestSalesPrepayment(SalesHeader_PT) then
                    Error(UnpostedPrepaymentAmountsErr, SalesHeader_PT."Document Type", SalesHeader_PT."No.");
        end;
    end;

    /// <summary>
    /// OnPerformManualReleaseOnBeforeTestSalesPrepayment.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="PreviewMode">Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure OnPerformManualReleaseOnBeforeTestSalesPrepayment(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var IsHandled: Boolean)
    var
        Location: Record Location;
    begin
        if SalesHeader."Location Code" <> '' then begin
            Location.Get(SalesHeader."Location Code");
            if Location."BET FN Prepay. per Whse. Shpt." then
                IsHandled := true;
        end;
    end;

    /// <summary>
    /// OnCodeOnAfterCalcShouldSetStatusPrepayment.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="PreviewMode">Boolean.</param>
    /// <param name="ShouldSetStatusPrepayment">Boolean.</param>
#pragma warning disable AA0150
    procedure OnCodeOnAfterCalcShouldSetStatusPrepayment(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var ShouldSetStatusPrepayment: Boolean)
#pragma warning restore AA0150
    var
        SalesLineDummy: Record "Sales Line";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
    begin
        if ShouldSetStatusPrepayment then
            ReleaseSalesDocument.CalcAndUpdateVATOnLines(SalesHeader, SalesLineDummy);
    end;

    /// <summary>
    /// SetSkipCheckReleaseRestrictions.
    /// </summary>
    /// <param name="SkipCheckReleaseRestrictionsParam">Boolean.</param>
    procedure SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictionsParam: Boolean)
    begin
        SkipCheckReleaseRestrictions := SkipCheckReleaseRestrictionsParam;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPriceExists_FN(SalesHeader_PT: Record "Sales Header"; var IsHandled: Boolean; SkipCheckReleaseRestriction: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure CheckExistsNotExplodeCombiItems(SalesHeader_PT: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    var
        SkipCheckReleaseRestrictions: Boolean;
}

