/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079216 "Ship-to Address List" extends "Ship-to Address List"
{
    layout
    {
        addafter("Location Code")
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
    }
}
