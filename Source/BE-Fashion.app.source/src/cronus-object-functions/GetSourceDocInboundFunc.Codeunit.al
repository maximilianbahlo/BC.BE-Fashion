codeunit 5138703 "Get Source Doc. Inbound Func."
{
    // beterna CLI 25.07.19 Objekt angelegt, - Code-Isolierung: Fkt. GetSingleInboundDoc aus COD 5751 kopiert
    //                                           - BEDAV FD 17.12.15 Errichtung Wareneingang aus Avis
    //                                           - BEDAV FD 15.03.16 Herkunftsbelege anhand "Destination Type" und "Destination No." holen


    trigger OnRun()
    begin
    end;

    procedure GetSingleInboundDoc_FN(var WhseReceiptHeader_PT: Record "Warehouse Receipt Header"; var IsHandled_P: Boolean)
    var
        WhseRqst_LT: Record "Warehouse Request";
        GetSourceDocuments_LR: Report "Get Source Documents";
        SourceDocSelection_LP: Page "Source Documents";
    begin
        // beterna CLI 25.07.19 aus COD5751 Fkt. GetSingleInboundDoc
        Clear(GetSourceDocuments_LR);
        WhseReceiptHeader_PT.Find();

        WhseRqst_LT.FilterGroup(2);
        WhseRqst_LT.SetRange(Type, WhseRqst_LT.Type::Inbound);
        WhseRqst_LT.SetRange("Location Code", WhseReceiptHeader_PT."Location Code");
        // Fashion : WhseRqst.FILTERGROUP(0);
        WhseRqst_LT.SetRange("Document Status", WhseRqst_LT."Document Status"::Released);
        WhseRqst_LT.SetRange("Completely Handled", false);

        // BEDAV FD 15.03.16...
        case WhseReceiptHeader_PT."Destination Type" of
            WhseReceiptHeader_PT."Destination Type"::Vendor:  // WE aus Bestellungen/Avisen
                begin
                    WhseReceiptHeader_PT.TestField("Destination No.");
                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Vendor);
                    WhseRqst_LT.SetRange("Destination No.", WhseReceiptHeader_PT."Destination No.");
                end;
            WhseReceiptHeader_PT."Destination Type"::Customer:  // WE aus VK-Reklamationen
                begin
                    WhseReceiptHeader_PT.TestField("Destination No.");
                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Customer);
                    WhseRqst_LT.SetRange("Destination No.", WhseReceiptHeader_PT."Destination No.");
                end;
            WhseReceiptHeader_PT."Destination Type"::Location:  // WE aus Umlagerungen
                begin
                    WhseReceiptHeader_PT.TestField("Destination No.");
                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Location);
                    WhseRqst_LT.SetRange("Destination No.", WhseReceiptHeader_PT."Destination No.");
                end;
        end;
        // ...BEDAV FD 15.03.16

        if WhseReceiptHeader_PT."Currency Code" <> '' then
            WhseRqst_LT.SetRange("Currency Code", WhseReceiptHeader_PT."Currency Code")
        else
            WhseRqst_LT.SetFilter("Currency Code", '=%1', '');

        WhseRqst_LT.FilterGroup(0);

        SourceDocSelection_LP.LookupMode(true);
        SourceDocSelection_LP.SetTableView(WhseRqst_LT);
        if SourceDocSelection_LP.RunModal() <> Action::LookupOK then
            exit;
        SourceDocSelection_LP.GetResult(WhseRqst_LT);

        GetSourceDocuments_LR.SetSuppressCommit(true);
        GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WhseReceiptHeader_PT);
        GetSourceDocuments_LR.UseRequestPage(false);
        GetSourceDocuments_LR.SetTableView(WhseRqst_LT);
        GetSourceDocuments_LR.RunModal();

        // beterna CLI 30.01.19...
        WhseReceiptHeader_PT.LockTable();;
        WhseReceiptHeader_PT.Get(WhseReceiptHeader_PT."No.");
        // ...beterna CLI 30.01.19

        WhseReceiptHeader_PT."Document Status" := WhseReceiptHeader_PT.GetHeaderStatus(0);
        WhseReceiptHeader_PT.Modify();

        OnAfterGetSingleInboundDoc_FN(WhseReceiptHeader_PT);
        IsHandled_P := true;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetSingleInboundDoc_FN(WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        // beterna CLI 25.07.19 aus COD5751
    end;

    [Scope('OnPrem')]
    procedure CreateFromAdvice_FN(AdviceHeader_PT: Record "Advice Header")
    begin
        // beterna CLI 25.07.19 aus COD5751
        // Create whse receipt from advice and show dialogs
        ShowDialog_FN(CreateFromAdviceHideDialog_FN(AdviceHeader_PT));
    end;

    [Scope('OnPrem')]
    procedure CreateFromAdviceHideDialog_FN(AdviceHeader_PT: Record "Advice Header"): Boolean
    var
        WhseRqst_LT: Record "Warehouse Request";
    begin
        // Create whse receipt from advice without dialogs
        FindWarehouseRequestForAdvice_FN(WhseRqst_LT, AdviceHeader_PT);
        exit(CreateWhseReceiptHeaderFromWhseRequest_FN(WhseRqst_LT));
    end;

    local procedure FindWarehouseRequestForAdvice_FN(var WhseRqst_PT: Record "Warehouse Request"; AdviceHeader_PT: Record "Advice Header")
    begin
        // Find warehouse request for advice
        with AdviceHeader_PT do begin
            TestField(Status, Status::Created);
            WhseRqst_PT.SetRange(Type, WhseRqst_PT.Type::Inbound);
            WhseRqst_PT.SetRange("Source Type", Database::"Advice Line");
            WhseRqst_PT.SetRange("Source Subtype", 0);
            WhseRqst_PT.SetRange("Source No.", "No.");
            WhseRqst_PT.SetRange("Document Status", WhseRqst_PT."Document Status"::Released);
            GetRequireReceiveRqst_FN(WhseRqst_PT);
        end;
    end;

    local procedure ShowDialog_FN(WhseReceiptCreated_P: Boolean)
    begin
        // beterna CLI 25.07.19
        GetSourceAdvices_GR.ShowReceiptDialog();
        if WhseReceiptCreated_P then
            OpenWarehouseReceiptPage_FN();
    end;

    local procedure CreateWhseReceiptHeaderFromWhseRequest_FN(var WarehouseRequest_PT: Record "Warehouse Request"): Boolean
    begin
        // beterna CLI 25.07.19
        // Create warehouse receipt header for given advice warehouse request
        if WarehouseRequest_PT.IsEmpty() then
            exit(false);

        // use global report becaus report saves own error messages in global vars
        Clear(GetSourceAdvices_GR);
        GetSourceAdvices_GR.UseRequestPage(false);
        GetSourceAdvices_GR.SetTableView(WarehouseRequest_PT);
        GetSourceAdvices_GR.SetHideDialog(true);
        GetSourceAdvices_GR.RunModal();

        exit(true);
    end;

    local procedure GetRequireReceiveRqst_FN(var WhseRqst_PT: Record "Warehouse Request")
    var
        Location_LT: Record Location;
        LocationCode_L: Text;
    begin
        // beterna CLI 25.07.19 aus COD5751
        if WhseRqst_PT.FindSet() then begin
            repeat
                if Location_LT.RequireReceive(WhseRqst_PT."Location Code") then
                    LocationCode_L += WhseRqst_PT."Location Code" + '|';
            until WhseRqst_PT.Next() = 0;
            if LocationCode_L <> '' then begin
                LocationCode_L := CopyStr(LocationCode_L, 1, StrLen(LocationCode_L) - 1);
                if LocationCode_L[1] = '|' then
                    LocationCode_L := '''''' + LocationCode_L;
            end;
            WhseRqst_PT.SetFilter("Location Code", LocationCode_L);
        end;
    end;

    local procedure OpenWarehouseReceiptPage_FN()
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
    begin
        // beterna CLI 25.07.19
        // Open warehouse receipt card for warehouse receipt that was created from advice
        GetSourceAdvices_GR.GetLastReceiptHeader(WarehouseReceiptHeader_LT);
        Page.Run(Page::"Warehouse Receipt", WarehouseReceiptHeader_LT);
    end;

    var
        GetSourceAdvices_GR: Report "Get Source Advices";
}

