/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079254 "BET FN Whse Pick Subp Ext" extends "Whse. Pick Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                Editable = false;
                ToolTip = 'Specifies the EAN-Code.';
                ApplicationArea = All;
            }
        }
        addlast(Control1)
        {
            field("BET FN Bin Ranking"; Rec."Bin Ranking")
            {
                ToolTip = 'Specifies the Bin Ranking.';
                ApplicationArea = All;
            }
            field("BET FN Sorting Sequence No."; Rec."Sorting Sequence No.")
            {
                ToolTip = 'Specifies the Sorting Sequence No.';
                ApplicationArea = All;
            }
            #region [pmde]
            field("BET FN Picking Carriage No"; Rec."BET FN Picking Carriage No")
            {
                Editable = false;
                ToolTip = 'Specifies the Picking Carriage No.';
                ApplicationArea = All;
            }
            field("BET FN Picking Container No."; Rec."BET FN Picking Container No")
            {
                Editable = false;
                ToolTip = 'Specifies the Picking Container No.';
                ApplicationArea = All;
            }
            #endregion [pmde]
        }
    }
}
