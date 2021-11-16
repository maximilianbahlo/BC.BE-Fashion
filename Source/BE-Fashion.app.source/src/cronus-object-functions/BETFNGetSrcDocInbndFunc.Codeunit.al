/// <summary>
/// [cronus-object-functions]
/// Modules: [advice]
/// </summary>
codeunit 5138703 "BET FN Get Src Doc Inbnd Func"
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
        GetSourceAdvices_LR: Report "BET FN Get Source Advices";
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
        case WhseReceiptHeader_PT."BET FN Destination Type" of
            WhseReceiptHeader_PT."BET FN Destination Type"::Vendor:  // WE aus Bestellungen/Avisen
                begin
                    WhseReceiptHeader_PT.TestField("BET FN Destination No");
                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Vendor);
                    WhseRqst_LT.SetRange("Destination No.", WhseReceiptHeader_PT."BET FN Destination No");
                end;
            WhseReceiptHeader_PT."BET FN Destination Type"::Customer:  // WE aus VK-Reklamationen
                begin
                    WhseReceiptHeader_PT.TestField("BET FN Destination No");
                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Customer);
                    WhseRqst_LT.SetRange("Destination No.", WhseReceiptHeader_PT."BET FN Destination No");
                end;
            WhseReceiptHeader_PT."BET FN Destination Type"::Location:  // WE aus Umlagerungen
                begin
                    WhseReceiptHeader_PT.TestField("BET FN Destination No");
                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Location);
                    WhseRqst_LT.SetRange("Destination No.", WhseReceiptHeader_PT."BET FN Destination No");
                end;
        end;
        // ...BEDAV FD 15.03.16

        if WhseReceiptHeader_PT."BET FN Currency Code" <> '' then begin
            WhseRqst_LT.SetRange("BET FN Currency Code", WhseReceiptHeader_PT."BET FN Currency Code");
        end else begin
            WhseRqst_LT.SetFilter("BET FN Currency Code", '=%1', '');
        end;

        WhseRqst_LT.FilterGroup(0);

        IsHandled_P := true;

        SourceDocSelection_LP.LookupMode(true);
        SourceDocSelection_LP.SetTableView(WhseRqst_LT);
        if SourceDocSelection_LP.RunModal() <> Action::LookupOK then
            exit;
        SourceDocSelection_LP.GetResult(WhseRqst_LT);

        WhseRqst_LT.FindFirst();
        if WhseRqst_LT."Source Document" = WhseRqst_LT."Source Document"::"BET FN Advice" then begin
            // [advice] warehouse request from advice
            GetSourceAdvices_LR.UseRequestPage(false);
            GetSourceAdvices_LR.SetOneCreatedReceiptHeader(WhseReceiptHeader_PT);
            GetSourceAdvices_LR.SetTableView(WhseRqst_LT);
            GetSourceAdvices_LR.SetHideDialog(true);
            GetSourceAdvices_LR.RunModal();
        end else begin
            GetSourceDocuments_LR.SetSuppressCommit(true);
            GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WhseReceiptHeader_PT);
            GetSourceDocuments_LR.UseRequestPage(false);
            GetSourceDocuments_LR.SetTableView(WhseRqst_LT);
            GetSourceDocuments_LR.RunModal();
        end;

        // beterna CLI 30.01.19...
        WhseReceiptHeader_PT.LockTable();
        ;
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

}

