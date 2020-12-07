/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079448 "BET FN Document Print Funcs"
{
    // beterna CLI 10.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD229 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure EmailPurchOrder_FN(PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 10.05.19
        DoPrintPurchHeader_FN(PurchaseHeader_PT, true);
    end;

    local procedure DoPrintPurchHeader_FN(PurchHeader_PT: Record "Purchase Header"; SendAsEmail_P: Boolean)
    var
        ReportSelection_LT: Record "Report Selections";
        DocName_L: Text[10];
        QuoteLbl: Label 'Quote';
        OrderLbl: Label 'Order';
    begin
        // beterna CLI 10.05.19
        PurchHeader_PT.SetRange("No.", PurchHeader_PT."No.");
        CalcPurchDisc(PurchHeader_PT);
        if SendAsEmail_P then begin
            case PurchHeader_PT."Document Type" of
                PurchHeader_PT."Document Type"::Quote:
                    DocName_L := QuoteLbl;
                PurchHeader_PT."Document Type"::"Blanket Order":
                    DocName_L := '';
                PurchHeader_PT."Document Type"::Order:
                    DocName_L := OrderLbl;
                PurchHeader_PT."Document Type"::"Return Order":
                    DocName_L := '';
            end;
            ReportSelection_LT.SendEmailToVendor(
              GetPurchDocTypeUsage(PurchHeader_PT).AsInteger(), PurchHeader_PT, PurchHeader_PT."No.", DocName_L, true, PurchHeader_PT."Buy-from Vendor No.")
        end else
            ReportSelection_LT.PrintForCust(GetPurchDocTypeUsage(PurchHeader_PT), PurchHeader_PT, PurchHeader_PT.FieldNo("Buy-from Vendor No."));
    end;

    local procedure GetPurchDocTypeUsage(PurchHeader_PT: Record "Purchase Header"): Enum "Report Selection Usage"
    var
        ReportSelections_LT: Record "Report Selections";
    begin
        // beterna CLI 10.05.19 aus COD229 kopiert
        case PurchHeader_PT."Document Type" of
            PurchHeader_PT."Document Type"::Quote:
                exit(ReportSelections_LT.Usage::"P.Quote");
            PurchHeader_PT."Document Type"::"Blanket Order":
                exit(ReportSelections_LT.Usage::"P.Blanket");
            PurchHeader_PT."Document Type"::Order:
                exit(ReportSelections_LT.Usage::"P.Order");
            PurchHeader_PT."Document Type"::"Return Order":
                exit(ReportSelections_LT.Usage::"P.Return");
            else
                Error('');
        end;
    end;

    local procedure CalcPurchDisc(var PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
        PurchSetup_LT: Record "Purchases & Payables Setup";
    begin
        // beterna CLI 10.05.19 aus COD229 kopiert
        PurchSetup_LT.Get();
        if PurchSetup_LT."Calc. Inv. Discount" then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
            PurchLine_LT.FindFirst();
            Codeunit.Run(Codeunit::"Purch.-Calc.Discount", PurchLine_LT);
            PurchHeader_PT.Get(PurchHeader_PT."Document Type", PurchHeader_PT."No.");
            Commit();
        end;
    end;
}

