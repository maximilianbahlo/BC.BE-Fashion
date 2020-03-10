pageextension 5079209 "Sales Return Orders Ext" extends "Sales Return Orders"
{
    layout
    {
        addafter(Description)
        {
            field("No. 2"; "No. 2")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field(Colour; Colour)
            {
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Variant Code"; "Variant Code")
            {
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
