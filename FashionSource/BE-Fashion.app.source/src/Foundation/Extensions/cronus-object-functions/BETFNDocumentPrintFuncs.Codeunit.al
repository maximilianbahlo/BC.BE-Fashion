/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079448 "BET FN Document Print Funcs"
{
    Access = Public;
    Permissions = tabledata "Report Selections" = r;

    /// <summary>
    /// EmailPurchOrderDirectly.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure EmailPurchOrderDirectly(PurchaseHeader_PT: Record "Purchase Header")
    begin
        DoPrintPurchHeader_FN(PurchaseHeader_PT, true);
    end;

    local procedure DoPrintPurchHeader_FN(PurchHeader_PT: Record "Purchase Header"; SendAsEmail_P: Boolean)
    var
        ReportSelection_LT: Record "Report Selections";
        DocumentPrint: Codeunit "Document-Print";
        OrderLbl: Label 'Purchase Order', MaxLength = 150;
        QuoteLbl: Label 'Purchase Quote', MaxLength = 150;
        DocName_L: Text[150];
    begin
        PurchHeader_PT.SetRange("No.", PurchHeader_PT."No.");
        DocumentPrint.CalcPurchDisc(PurchHeader_PT);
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
              DocumentPrint.GetPurchDocTypeUsage(PurchHeader_PT).AsInteger(), PurchHeader_PT, PurchHeader_PT."No.", DocName_L, true, PurchHeader_PT."Buy-from Vendor No.")
        end else
            ReportSelection_LT.PrintForCust(DocumentPrint.GetPurchDocTypeUsage(PurchHeader_PT), PurchHeader_PT, PurchHeader_PT.FieldNo("Buy-from Vendor No."));
    end;
}

