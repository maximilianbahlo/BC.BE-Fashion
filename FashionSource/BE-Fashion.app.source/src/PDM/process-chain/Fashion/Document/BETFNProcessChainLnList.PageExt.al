pageextension 5079299 "BET FN Process Chain Ln List" extends "Process Chain Ln List"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Visible = ShowColourFields;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = ShowColourFields;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Visible = ShowColourFields;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Visible = ShowColourFields;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        ProcessChainQtyType: Enum "Process Chain Qty Type";
    begin
        ShowColourFields := (Rec."Quantity Type" = ProcessChainQtyType::"One Variant") or (Rec."Quantity Type" = ProcessChainQtyType::"One Variant per Colour");
    end;

    var
        ShowColourFields: Boolean;
}
