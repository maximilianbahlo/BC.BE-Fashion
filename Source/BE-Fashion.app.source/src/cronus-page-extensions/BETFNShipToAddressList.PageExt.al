/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079216 "BET FN Ship To Address List" extends "Ship-to Address List"
{
    layout
    {
        addafter("Location Code")
        {
            field("BET FN Distribution Center"; Rec."BET FN Distribution Center")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Distribution Center.';
            }
            field("BET FN Src Shp To Addr Cust No"; Rec."BET FN Src Shp To Addr Cust No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Ship-to-Address Customer No.';
                Editable = false;
            }
            field("BET FN Source Ship To Code"; Rec."BET FN Source Ship To Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Ship-to Code.';
                Editable = false;
            }
        }
    }
}
