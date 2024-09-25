/// <summary>
/// PageExtension BET FN Posted Trans Rcpt Ext (ID 5079263) extends Record Posted Transfer Receipt.
/// </summary>
pageextension 5079263 "BET FN Posted Trans Rcpt Ext" extends "Posted Transfer Receipt"
{
    layout
    {
        addafter("Posting Date")
        {
            field("BET FN Source Type"; Rec."BET FN Source Type2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Type.';
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source No.';
                Editable = false;

                trigger OnDrillDown()
                var
                    BETFNTransferHeaderFunctions: Codeunit "BET FN Transfer Header Funcs";
                begin
                    BETFNTransferHeaderFunctions.DrillDownSourceNo(Rec."BET FN Source No", Rec."BET FN Source Type2");
                end;
            }
        }
    }
}