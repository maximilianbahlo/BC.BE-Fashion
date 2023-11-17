/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079215 "BET FN Ship To Address Ext" extends "Ship-to Address"
{
    layout
    {
        addafter(Name)
        {
            field("BET FN Name 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Name 2.';
            }
        }

        addafter("Last Date Modified")
        {
            field("BET FN Distribution Center"; Rec."BET FN Distribution Center")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Distribution Center.';
            }
            field("BET FN Src Shp To Addr Cust No"; Rec."BET FN Src Shp To Addr Cust No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Ship-to-Address Customer No.';
                Editable = false;
            }
            field("BET FN Source Ship To Code"; Rec."BET FN Source Ship To Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Ship-to Code.';
                Editable = false;
            }
        }

        addafter(General)
        {
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN No Of GLN"; Rec."BET FN No Of GLN")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of GLN.';
                }
            }
        }
    }
}
