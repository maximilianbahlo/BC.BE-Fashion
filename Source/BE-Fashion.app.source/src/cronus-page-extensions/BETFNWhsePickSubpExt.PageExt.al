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
            field("EAN-Code"; "BET FN EAN Code")
            {
                Editable = false;
            }
        }
        addlast(Control1)
        {
            field("Bin Ranking"; "Bin Ranking")
            {
            }
            field("Sorting Sequence No."; "Sorting Sequence No.")
            {
            }
            #region [pmde]
            field("Picking Carriage No."; "BET FN Picking Carriage No")
            {
                Editable = false;
            }
            field("Picking Container No."; "Picking Container No.")
            {
                Editable = false;
            }
            #endregion [pmde]
        }
    }
}
