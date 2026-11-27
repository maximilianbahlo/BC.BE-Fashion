namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Traces the selected sales and purchase posting roles without replacing real posting.
/// </summary>
codeunit 91057 "Comm Contract Entry Poster" implements ICommissionEntryPoster
{
    Access = Internal;

    var
        UnsupportedContextErr: Label 'The commission posting test adapter does not support table %1.', Comment = '%1 = Table ID';

    procedure PostInvoice(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef)
    begin
        Resolve(PostedHeader, 'PostInvoice').PostInvoice(PostedLine, PostedHeader, SourceLine);
    end;

    procedure PostCreditMemo(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef)
    begin
        Resolve(PostedHeader, 'PostCreditMemo').PostCreditMemo(PostedLine, PostedHeader, SourceLine);
    end;

    procedure MarkHeaderPosted(PostedHeader: RecordRef; SourceHeader: RecordRef)
    begin
        Resolve(SourceHeader, 'MarkHeaderPosted').MarkHeaderPosted(PostedHeader, SourceHeader);
    end;

    local procedure Resolve(Context: RecordRef; Method: Text): Interface ICommissionEntryPoster
    var
        PurchaseDefault: Codeunit PurchCommEntryPosterDef;
        SalesDefault: Codeunit SalesCommEntryPosterDef;
        TestProfile: Codeunit "Commission Test Profile";
    begin
        case Context.Number() of
            Database::"Sales Header", Database::"Sales Invoice Header", Database::"Sales Cr.Memo Header":
                begin
                    TestProfile.RecordCall('Sales Entry Poster', Method);
                    exit(SalesDefault);
                end;
            Database::"Purchase Header", Database::"Purch. Inv. Header", Database::"Purch. Cr. Memo Hdr.":
                begin
                    TestProfile.RecordCall('Purchase Entry Poster', Method);
                    exit(PurchaseDefault);
                end;
        end;
        Error(UnsupportedContextErr, Context.Number());
    end;
}