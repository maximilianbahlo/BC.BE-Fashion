/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079253 "BET FN Warehouse Pick Ext" extends "Warehouse Pick"
{
    layout
    {
        #region [pmde]
        addafter(General)
        {
            group(BEFashion)
            {
                Caption = 'BE-Fashion';
                field("Picking Type"; Rec."BET FN Picking Type")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Picking Type.';
                }
                field("Whse. Document Type"; Rec."BET FN Whse Document Type")
                {
                    ToolTip = 'Specifies the Warehouse Document Type.';
                }
                field("Whse. Document No."; Rec."BET FN Whse Document No")
                {
                    ToolTip = 'Specifies the Warehouse Document No.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Picking Carriage No."; Rec."BET FN Picking Carriage No")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Picking Carriage No.';
                }
            }
        }
        #endregion [pmde]
    }
}
