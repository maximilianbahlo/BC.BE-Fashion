/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079209 "BET FN Sales Return Orders Ext" extends "Sales Return Orders"
{
    layout
    {
        addafter(Description)
        {
            field("No. 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Variant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Variant Code.';
                Visible = false;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action("BET FN Delete Invoiced Orders")
            {
                ApplicationArea = SalesReturnOrder;
                Caption = 'Delete Invoiced Orders';
                Image = Delete;
                RunObject = Report "Delete Invd Sales Ret. Orders";
                ToolTip = 'Delete orders that were not automatically deleted after completion. For example, when several sales orders were completed by a single invoice.';
                Visible = false;
            }
        }
    }
}
