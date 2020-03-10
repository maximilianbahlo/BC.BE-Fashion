codeunit 5079454 "Page Management Functions"
{
    // beterna CLI 17.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD700 zum Aufruf der FN-Pages ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetPageID_FN(RecordRef_P: RecordRef; var PageID_P: Integer)
    var
        PageID_L: Integer;
    begin
        // beterna CLI 17.05.19
        PageID_L := GetConditionalCardPageID_FN(RecordRef_P);
        if PageID_L <> 0 then
            PageID_P := PageID_L;
    end;
    
    local procedure GetConditionalCardPageID_FN(RecordRef: RecordRef): Integer
    begin
        // beterna CLI 17.05.19 analog COD700
        case RecordRef.Number() of
            Database::"Sales Header":
                exit(GetSalesHeaderPageID_FN(RecordRef));
            Database::"Purchase Header":
                exit(GetPurchaseHeaderPageID_FN(RecordRef));
        end;
        exit(0);
    end;

    local procedure GetSalesHeaderPageID_FN(RecordRef: RecordRef): Integer
    var
        SalesHeader: Record "Sales Header";
    begin
        // beterna CLI 17.05.19
        RecordRef.SetTable(SalesHeader);
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                exit(Page::"Sales Order");
        end;
        exit(0);
    end;

    local procedure GetPurchaseHeaderPageID_FN(RecordRef: RecordRef): Integer
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        // beterna CLI 17.05.19
        RecordRef.SetTable(PurchaseHeader);
        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Order:
                exit(Page::"Purchase Order");
            PurchaseHeader."Document Type"::Invoice:
                exit(Page::"Purchase Invoice");
        end;
        exit(0);
    end;
}

