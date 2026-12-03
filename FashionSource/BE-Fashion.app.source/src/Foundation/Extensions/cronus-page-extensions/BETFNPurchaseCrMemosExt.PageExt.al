/// <summary>
/// [cronus-page-extensions]
/// Modules: [edi]
/// </summary>
pageextension 5407573 "BET FN Purchase Cr Memos Ext" extends "Purchase Credit Memos"
{
    layout
    {
        addafter("Vendor Authorization No.")
        {
            field("BET FN Doc. Amount Incl. VAT D"; Rec."BET FN Doc. Amount Incl. VAT D")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = ShowDocTotalDiff;
            }
            field("BET FN Doc. Amount VAT D"; Rec."BET FN Doc. Amount VAT D")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = ShowDocTotalDiff;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        ShowDocTotalDiff := BETFNDocTotalCheckMgt.IsDocTotalDiffVisible(Enum::"Purchase Document Type"::"Credit Memo");
    end;

    var
        ShowDocTotalDiff: Boolean;
}
