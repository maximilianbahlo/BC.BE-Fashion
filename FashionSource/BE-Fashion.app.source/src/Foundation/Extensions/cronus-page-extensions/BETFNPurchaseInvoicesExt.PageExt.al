/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407873 "BET FN Purchase Invoices Ext" extends "Purchase Invoices"
{
    layout
    {
        addafter("Vendor Authorization No.")
        {
            field("BET FN Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Shipment No.';
            }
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
        ShowDocTotalDiff := BETFNDocTotalCheckMgt.IsDocTotalDiffVisible(Enum::"Purchase Document Type"::Invoice);
    end;

    var
        ShowDocTotalDiff: Boolean;
}
