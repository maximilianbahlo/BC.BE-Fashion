codeunit 5079370 "BET FN IC Drop Shipping Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = r;

    procedure CheckWarehouseSetupForLocation(Location: Record Location)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCheckWarehouseSetupForLocation(Location, IsHandled);
        if IsHandled then
            exit;

        if Location."BET FN IC Drop Shipping" then begin
            Location.TestField("Require Receive", false);
            if not Location."BET FN Prepay. per Whse. Shpt." then
                Location.TestField("Require Shipment", false);
        end;
    end;

    procedure SetCompanyNameForAvailCalc(SalesLine: Record "Sales Line"; var CompanyNameString: Text[30])
    var
        Location: Record Location;
        IsHandled: Boolean;
    begin
        OnBeforeSetCompanyNameForAvailCalc(SalesLine, CompanyNameString, IsHandled);
        if IsHandled then
            exit;

        if IsFNICDropShipping(SalesLine."Location Code") then begin
            Location.Get(SalesLine."Location Code");
            CompanyNameString := Location."BET FN Attached To Company";
        end;
    end;

    procedure SetDropShipmentInSalesLine(var SalesLine: Record "Sales Line")
    begin
        if (SalesLine."Document Type" = SalesLine."Document Type"::Order) and (SalesLine.Type = SalesLine.Type::Item) and (SalesLine."No." <> '') then
            if IsFNICDropShipping(SalesLine."Location Code") then
                SalesLine."Drop Shipment" := true;
    end;

    procedure CheckValidateLocationCodeInSalesHeader(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header")
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        SalesLine: Record "Sales Line";
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) and (SalesHeader."Location Code" <> xSalesHeader."Location Code") then begin
                SalesLine.Reset();
                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader."No.");
                if not SalesLine.IsEmpty() then
                    CheckValidateLocation(SalesHeader."Location Code", xSalesHeader."Location Code");

                SalesHeader."BET FN IC Drop Shipping" := IsFNICDropShipping(SalesHeader."Location Code");
            end;
    end;

    procedure CheckValidateLocationCodeInSalesLine(SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if (SalesLine."Document Type" in [SalesLine."Document Type"::Order, SalesLine."Document Type"::"Return Order"]) and (SalesLine."Location Code" <> xSalesLine."Location Code") then
                CheckValidateLocation(SalesLine."Location Code", xSalesLine."Location Code");
    end;

    local procedure CheckValidateLocation(LocationCode: Code[10]; xLocationCode: Code[10])
    var
        Location: Record Location;
        xLocation: Record Location;
        IsHandled: Boolean;
        LocationErr: Label 'You are not allowed to change the location in connection with the IC drop shipment transaction if document lines already exist.';
    begin
        OnBeforeCheckLocation(LocationCode, xLocationCode, IsHandled);
        if IsHandled then
            exit;
        if Location.Get(LocationCode) or xLocation.Get(xLocationCode) then
            if Location."BET FN IC Drop Shipping" or xLocation."BET FN IC Drop Shipping" then
                Error(LocationErr);
    end;

    procedure IsFNICDropShipping(LocationCode: Code[10]): Boolean
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        Location: Record Location;
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."Use Fashion IC" and BETFNIntercompanySetup."IC Drop Shipping" then
            if Location.Get(LocationCode) and Location."BET FN IC Drop Shipping" then
                exit(true);
        exit(false);
    end;

    procedure ShowIgnoreInvoiceSequenceWarning(BETFNIntercompanySetup: Record "BET FN Intercompany Setup"; xBETFNIntercompanySetup: Record "BET FN Intercompany Setup")
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IgnoreInvSequenceMsg: Label 'Warning: This will irgnore the invoicing sequence of the documents using drop shipment. Take care that this setting will not have a negative impact to the item application entry.';
    begin
        if BETFNIntercompanySetup."Ignore Invoicing Sequence" <> xBETFNIntercompanySetup."Ignore Invoicing Sequence" then
            if BETFNIntercompanySetup."Ignore Invoicing Sequence" then begin
                if not BETFNIntercompanySetup."IC Drop Shipping" then
                    BETFNHelpersSetup.TestSetupFields(Database::"BET FN Intercompany Setup", BETFNIntercompanySetup.FieldNo("IC Drop Shipping"));
                Message(IgnoreInvSequenceMsg);
            end;
    end;

    [Obsolete('#48627 Pending removal - event is removed by MS (will be removed in BC 30.0)', '28.0')]
    procedure CheckIgnoreInvoiceSequence(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if IsFNICDropShipping(LocationCode) then begin
            BETFNIntercompanySetup.Get();
            if BETFNIntercompanySetup."Ignore Invoicing Sequence" then
                IsHandled := true;
        end;
    end;

    procedure GetICDropShippingDocuments(var SalesHeader: Record "Sales Header"; var SalesHeader2: Record "Sales Header"; var PurchaseHeader: Record "Purchase Header"; SourceRecordVariant: Variant)
    var
        PurchaseHeader2: Record "Purchase Header";
        SalesHeader3: Record "Sales Header";
        SourceRecordRef: RecordRef;
        DocTypeFieldRef: FieldRef;
        PurchaseDocumentType: Enum "Purchase Document Type";
        SalesDocumentType: Enum "Sales Document Type";
    begin
        Clear(SalesHeader);
        Clear(SalesHeader2);
        Clear(PurchaseHeader);

        if not SourceRecordVariant.IsRecord() then
            exit;

        SourceRecordRef.GetTable(SourceRecordVariant);
        SourceRecordRef.SetRecFilter();
        if not SourceRecordRef.FindFirst() then
            exit;

        DocTypeFieldRef := SourceRecordRef.Field(1);
        SalesDocumentType := DocTypeFieldRef.Value();
        PurchaseDocumentType := DocTypeFieldRef.Value();

        case SourceRecordRef.Number() of
            Database::"Sales Header":
                begin
                    SourceRecordRef.SetTable(SalesHeader3);
                    if not SalesHeader3."BET FN IC Drop Shipping" then
                        exit;

                    if SalesHeader3."BET FN Final Customer No." = '' then begin
                        if SalesHeader.Get(SalesHeader3."Document Type", SalesHeader3."No.") then;
                        SalesHeader2.ChangeCompany(SalesHeader3."BET FN ICDS Company Name");
                        if SalesHeader2.Get(SalesHeader3."Document Type", SalesHeader3."BET FN ICDS Sales Doc. No.") then;
                    end else begin
                        SalesHeader.ChangeCompany(SalesHeader3."BET FN ICDS Company Name");
                        if SalesHeader.Get(SalesHeader3."Document Type", SalesHeader3."BET FN ICDS Sales Doc. No.") then;
                        if SalesHeader2.Get(SalesHeader3."Document Type", SalesHeader3."No.") then;
                        PurchaseHeader.ChangeCompany(SalesHeader3."BET FN ICDS Company Name");
                    end;
                    if PurchaseHeader.Get(PurchaseDocumentType, SalesHeader2."BET FN Intercompany Source No") then;
                end;
            Database::"Purchase Header":
                begin
                    SourceRecordRef.SetTable(PurchaseHeader2);
                    if not PurchaseHeader2."BET FN IC Drop Shipping" then
                        exit;

                    if PurchaseHeader.Get(PurchaseHeader2."Document Type", PurchaseHeader2."No.") then begin
                        SalesHeader2.ChangeCompany(PurchaseHeader."BET FN Intercompany Dest Co");
                        if SalesHeader2.Get(SalesDocumentType, PurchaseHeader."BET FN Intercompany Dest No") then;
                        if SalesHeader.Get(SalesDocumentType, SalesHeader2."BET FN ICDS Sales Doc. No.") then;
                    end;
                end;
        end;
    end;

    procedure OpenICDropShippingSalesOrder(SalesHeader: Record "Sales Header"; CompanyNameText: Text)
    var
        ICDSDocURL: Text;
    begin
        if CompanyNameText = CompanyName() then
            exit;

        ICDSDocURL := System.GetUrl(CurrentClientType(), CompanyNameText, ObjectType::Page, Page::"Sales Order", SalesHeader);
        System.Hyperlink(ICDSDocURL);
    end;

    procedure OpenICDropShippingPurchaseOrder(PurchaseHeader: Record "Purchase Header"; CompanyNameText: Text; SourceRecordVariant: Variant)
    var
        SourceRecordRef: RecordRef;
        ICDSDocURL: Text;
    begin
        SourceRecordRef.GetTable(SourceRecordVariant);
        if SourceRecordRef.Number() = Database::"Purchase Header" then
            exit;

        ICDSDocURL := System.GetUrl(CurrentClientType(), CompanyNameText, ObjectType::Page, Page::"Purchase Order", PurchaseHeader);
        System.Hyperlink(ICDSDocURL);
    end;

    procedure OpenICDropShippingSalesReturnOrder(SalesHeader: Record "Sales Header"; CompanyNameText: Text)
    var
        ICDSDocURL: Text;
    begin
        if CompanyNameText = CompanyName() then
            exit;

        ICDSDocURL := System.GetUrl(CurrentClientType(), CompanyNameText, ObjectType::Page, Page::"Sales Return Order", SalesHeader);
        System.Hyperlink(ICDSDocURL);
    end;

    procedure OpenICDropShippingPurchaseReturnOrder(PurchaseHeader: Record "Purchase Header"; CompanyNameText: Text; SourceRecordVariant: Variant)
    var
        SourceRecordRef: RecordRef;
        ICDSDocURL: Text;
    begin
        SourceRecordRef.GetTable(SourceRecordVariant);
        if SourceRecordRef.Number() = Database::"Purchase Header" then
            exit;

        ICDSDocURL := System.GetUrl(CurrentClientType(), CompanyNameText, ObjectType::Page, Page::"Purchase Return Order", PurchaseHeader);
        System.Hyperlink(ICDSDocURL);
    end;

    procedure CheckAllowManualPost(SalesHeader: Record "Sales Header")
    var
        NotAllowedToPostErr: Label 'Sales return order %1 must be posted by posting the assigned purchase return order.', Comment = '%1 Sales Return Order No.';
    begin
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Return Order" then
            if IsFNICDropShipping(SalesHeader."Location Code") and SalesHeader."BET FN IC Drop Shipping" then
                Error(NotAllowedToPostErr, SalesHeader."No.");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckLocation(LocationCode: Code[10]; xLocationCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWarehouseSetupForLocation(Location: Record Location; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetCompanyNameForAvailCalc(SalesLine: Record "Sales Line"; var CompanyNameString: Text[30]; var IsHandled: Boolean)
    begin
    end;
}