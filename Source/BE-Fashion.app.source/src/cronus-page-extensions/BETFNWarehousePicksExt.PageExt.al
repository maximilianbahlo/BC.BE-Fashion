/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079256 "BET FN Warehouse Picks Ext" extends "Warehouse Picks"
{
    layout
    {
        addafter("No.")
        {
            #region [pmde]
            field("BET FN Picking Type"; Rec."BET FN Picking Type")
            {
                Editable = false;
                ToolTip = 'Specifies the Picking Type.';
                ApplicationArea = All;
            }
            field("BET FN Whse Document Type"; Rec."BET FN Whse Document Type")
            {
                ToolTip = 'Specifies the Whse. Document Type.';
                ApplicationArea = All;
            }
            field("BET FN Whse Document No"; Rec."BET FN Whse Document No")
            {
                ToolTip = 'Specifies the Whse. Document No.';
                ApplicationArea = All;
            }
            field("BET FN Picking Carriage No"; Rec."BET FN Picking Carriage No")
            {
                Editable = false;
                ToolTip = 'Specifies the Picking Carriage No.';
                ApplicationArea = All;
            }
            field("BET FN Shipment Date"; Rec."Shipment Date")
            {
                ToolTip = 'Specifies the Shipment Date.';
                ApplicationArea = All;
            }
            #endregion [pmde]
        }
    }
}
