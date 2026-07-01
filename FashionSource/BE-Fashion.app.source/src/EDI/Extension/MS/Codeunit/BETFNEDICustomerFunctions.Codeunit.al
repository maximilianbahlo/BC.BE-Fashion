/// <summary>
/// [document-sending]
/// Modules:
/// </summary>
codeunit 5407508 "BET FN EDI Customer Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Partner" = r,
        tabledata "BET FN Type Of Send Document" = r;

    procedure ValidateTypeOfSendCrMemo(var Customer: Record Customer)
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
    begin
        if Customer."BET FN Type Of Send Cr Memo" <> '' then begin
            BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Cr Memo");
            case BETFNTypeofSendDocument.Type of
                BETFNTypeofSendDocument.Type::"Sales Cr.Memo":
                    if BETFNTypeofSendDocument.EDI then begin
                        Customer.TestField("BET FN EDI Partner Code");
                        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
                        // vll. Testfield auf Out Invoic?
                    end;
            end;
        end;
    end;

    procedure ValidateTypeOfSendInvoice(var Customer: Record Customer)
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
    begin
        if Customer."BET FN Type Of Send Invoice" <> '' then begin
            BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Invoice");
            case BETFNTypeofSendDocument.Type of
                BETFNTypeofSendDocument.Type::"Sales Invoice":
                    if BETFNTypeofSendDocument.EDI then begin
                        Customer.TestField("BET FN EDI Partner Code");
                        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
                        // vll. Testfield auf Out Invoic?
                    end;
            end;
        end;
    end;
}
