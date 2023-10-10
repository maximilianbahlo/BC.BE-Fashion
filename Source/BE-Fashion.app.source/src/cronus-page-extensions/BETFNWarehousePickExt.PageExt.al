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
            group("BET FN BEFashion")
            {
                Caption = 'BE-terna Fashion';
                field("BET FN Picking Type"; Rec."BET FN Picking Type")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Picking Type.';
                    ApplicationArea = All;
                }
                field("BET FN Whse Document Type"; Rec."BET FN Whse Document Type")
                {
                    ToolTip = 'Specifies the Warehouse Document Type.';
                    ApplicationArea = All;
                }
                field("BET FN Whse Document No"; Rec."BET FN Whse Document No")
                {
                    ToolTip = 'Specifies the Warehouse Document No.';
                    ApplicationArea = All;
                }
                field("BET FN Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                    ApplicationArea = All;
                }
                field("BET FN Picking Carriage No"; Rec."BET FN Picking Carriage No")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Picking Carriage No.';
                    ApplicationArea = All;
                }
            }
        }
        #endregion [pmde]
    }
}
