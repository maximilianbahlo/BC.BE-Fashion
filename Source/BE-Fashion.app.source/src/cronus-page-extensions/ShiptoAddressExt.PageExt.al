/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079215 "Ship-to Address Ext" extends "Ship-to Address"
{
    layout
    {
        addafter(Name)
        {
            field("Name 2"; "Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Name 2.';
            }
        }

        addafter("Last Date Modified")
        {
            field("Distribution Center"; "Distribution Center")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Distribution Center.';
            }
            field("Source Ship-to-Addr. Cust. No."; "Source Ship-to-Addr. Cust. No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Ship-to-Address Customer No.';
                Editable = false;
            }
            field("Source Ship-to Code"; "Source Ship-to Code")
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
                field("No. of GLN"; "No. of GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of GLN.';
                }
            }
        }
    }
}
