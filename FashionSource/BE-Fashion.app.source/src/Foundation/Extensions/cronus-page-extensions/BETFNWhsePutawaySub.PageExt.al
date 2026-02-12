pageextension 5079279 "BET FN Whse. Put-away Sub." extends "Whse. Put-away Subform"
{
    layout
    {
        modify(Description)
        {
            Visible = false;
        }

        modify("Due Date")
        {
            Visible = false;
        }

        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Variant Code")
        {
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                Editable = false;
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
            }

            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }

            field("BET FN Colour"; Rec."BET FN Colour")
            {
                Editable = false;
                ApplicationArea = All;
            }

            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                Editable = false;
                ApplicationArea = All;
            }

            field("BET FN Size"; Rec."BET FN Size")
            {
                Editable = false;
                ApplicationArea = All;
            }
        }
    }
}