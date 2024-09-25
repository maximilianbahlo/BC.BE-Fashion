/// <summary>
/// PageExtension BET FN Posted Trans Shpt Ext (ID 5079202) extends Record Posted Transfer Shipment.
/// </summary>
pageextension 5079202 "BET FN Posted Trans Shpt Ext" extends "Posted Transfer Shipment"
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