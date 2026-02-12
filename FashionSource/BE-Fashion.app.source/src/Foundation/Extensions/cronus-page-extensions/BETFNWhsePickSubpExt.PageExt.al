/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079254 "BET FN Whse Pick Subp Ext" extends "Whse. Pick Subform"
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

        addlast(Control1)
        {
            field("BET FN Bin Ranking"; Rec."Bin Ranking")
            {
                ToolTip = 'Specifies the Bin Ranking.';
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Sorting Sequence No."; Rec."Sorting Sequence No.")
            {
                ToolTip = 'Specifies the Sorting Sequence No.';
                ApplicationArea = All;
                Visible = false;
            }
            #region [pmde]
            field("BET FN Picking Carriage No"; Rec."BET FN Picking Carriage No")
            {
                Editable = false;
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Picking Container No."; Rec."BET FN Picking Container No")
            {
                Editable = false;
                ApplicationArea = All;
                Visible = false;
            }
            #endregion [pmde]
        }
    }
}
