pageextension 5079260 "BET FN Pr List Line Review Ext" extends "Price List Line Review"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour Code"; Rec."BET FN Colour Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
        }

        addlast(Control1)
        {
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Editable = false;
            }
            // BET FN Sales Price list - ggf entfernen
            //     field("BET FN Price List Code"; Rec."BET FN Price List Code")
            //     {
            //         ApplicationArea = All;
            //         Tooltip = 'Specifies the Price List Code.';
            //         Editable = false;
            //     }
        }

        modify("Unit of Measure Code")
        {
            Visible = false;
        }

        modify("Minimum Quantity")
        {
            Visible = false;
        }

        addafter("Unit Price")
        {
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
            }
        }
    }

}
