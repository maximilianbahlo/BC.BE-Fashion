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
            field("Picking Type"; Rec."BET FN Picking Type")
            {
                Editable = false;
                ToolTip = 'Specifies the Picking Type.';
            }
            field("Whse. Document Type"; Rec."BET FN Whse Document Type")
            {
                ToolTip = 'Specifies the Whse. Document Type.';
            }
            field("Whse. Document No."; Rec."BET FN Whse Document No")
            {
                ToolTip = 'Specifies the Whse. Document No.';
            }
            field("Picking Carriage No."; Rec."BET FN Picking Carriage No")
            {
                Editable = false;
                ToolTip = 'Specifies the Picking Carriage No.';
            }
            field("Shipment Date"; Rec."Shipment Date")
            {
                ToolTip = 'Specifies the Shipment Date.';
            }
            #endregion [pmde]
        }
    }
}
