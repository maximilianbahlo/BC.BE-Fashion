/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079209 "Sales Return Orders Ext" extends "Sales Return Orders"
{
    layout
    {
        addafter(Description)
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Variant Code"; "Variant Code")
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
            action("Delete Invoiced Orders")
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
