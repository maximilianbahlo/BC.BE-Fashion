/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581081 "BET FN Item Restg Fst Rcpt Ds"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "BET FN Item Restg First Rcpt D";
    Caption = 'Item Restacking First Receipt Dates';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Variant Code field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Text field.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size Run field.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the First Receipt Date field.';
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
    }
}
