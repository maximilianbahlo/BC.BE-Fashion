/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079255 "BET FN Regd Pick Subp Ext" extends "Registered Pick Subform"
{
    layout
    {
        addlast(Control1)
        {
            #region [pmde]
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Caption = 'EAN-Code';
                ToolTip = 'Specifies the EAN-Code.';
            }
            field("Whse. Document Type"; Rec."Whse. Document Type")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Document Type';
                ToolTip = 'Specifies the Warehouse Document Type.';
            }
            field("Whse. Document No."; Rec."Whse. Document No.")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Document No.';
                ToolTip = 'Specifies the Warehouse Document No.';
            }
            field("Whse. Document Line No."; Rec."Whse. Document Line No.")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Document Line No.';
                ToolTip = 'Specifies the Warehouse Document Line No.';
            }
            field("Picking Carriage No."; Rec."BET FN Picking Carriage No")
            {
                ApplicationArea = All;
                Caption = 'Picking Carriage No.';
                ToolTip = 'Specifies the Picking Carriage No.';
            }
            field("Picking Container No."; Rec."BET FN Picking Container No")
            {
                ApplicationArea = All;
                Caption = 'Picking Container No.';
                ToolTip = 'Specifies the Picking Container No.';
            }
            #endregion [pmde]
        }
    }
}
