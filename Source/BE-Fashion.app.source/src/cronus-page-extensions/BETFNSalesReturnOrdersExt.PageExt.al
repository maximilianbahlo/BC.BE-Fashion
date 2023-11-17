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
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Variant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Variant Code.';
                Visible = false;
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action("BET FN Delete Invoiced Orders")
            {
                ApplicationArea = SalesReturnOrder;
                Caption = 'Delete Invoiced Orders';
                Image = Delete;
                RunObject = report "Delete Invd Sales Ret. Orders";
                ToolTip = 'Delete orders that were not automatically deleted after completion. For example, when several sales orders were completed by a single invoice.';
                Visible = false;
            }
        }
    }
}
