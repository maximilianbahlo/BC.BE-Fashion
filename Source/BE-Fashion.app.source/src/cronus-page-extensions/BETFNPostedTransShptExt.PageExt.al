pageextension 5079202 "BET FN Posted Trans Shpt Ext" extends "Posted Transfer Shipment"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Source Type"; Rec."BET FN Source Type2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type.';
                Editable = false;
            }
            field("Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source No.';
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