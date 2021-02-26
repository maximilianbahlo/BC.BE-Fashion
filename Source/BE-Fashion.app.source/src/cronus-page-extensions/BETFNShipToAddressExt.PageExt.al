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
            field("Name 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Name 2.';
            }
        }

        addafter("Last Date Modified")
        {
            field("Distribution Center"; Rec."BET FN Distribution Center")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Distribution Center.';
            }
            field("Source Ship-to-Addr. Cust. No."; Rec."BET FN Src Shp To Addr Cust No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Ship-to-Address Customer No.';
                Editable = false;
            }
            field("Source Ship-to Code"; Rec."BET FN Source Ship To Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Ship-to Code.';
                Editable = false;
            }
        }

        addafter(General)
        {
            group(EDI)
            {
                Caption = 'EDI';
                field("No. of GLN"; Rec."BET FN No Of GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of GLN.';
                }
            }
        }
    }
}
