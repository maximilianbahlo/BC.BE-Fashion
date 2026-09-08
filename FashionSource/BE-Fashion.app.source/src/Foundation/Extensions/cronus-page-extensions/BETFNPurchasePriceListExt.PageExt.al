/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079265 "BET FN Purchase Price List Ext" extends "Purchase Price List"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }

    actions
    {
        addfirst(Processing)
        {
            action("BET FN Show Source Document")
            {
                AccessByPermission = tabledata "Sales Price Access" = r;
                ApplicationArea = Basic, Suite;
                Caption = 'Open Source Document';
                Image = Price;
                ToolTip = 'Show the source document of the price line.';

                trigger OnAction()
                var
                    BETFNPriceListMgt: Codeunit "BET FN Price Calculation Mgt";
                begin
                    BETFNPriceListMgt.LookupBETFNPriceListSourceType(Rec."BET FN Source Type", Rec."BET FN Source ID");
                end;

            }
        }
    }
}
