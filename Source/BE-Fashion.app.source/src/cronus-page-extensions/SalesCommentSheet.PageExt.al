pageextension 5407893 "Sales Comment Sheet Ext" extends "Sales Comment Sheet"
{
    layout
    {
        addafter(Comment)
        {
            field("Source Document Type"; "Source Document Type")
            {
                Visible = ControlVisible_G;
            }
            field("Source No."; "Source No.")
            {
                Visible = ControlVisible_G;
            }
            field("Order Confirmation"; "Order Confirmation")
            {
            }
            field("Picking Document"; "Picking Document")
            {
            }
            field("Delivery Note"; "Delivery Note")
            {
            }
            field(Invoice; Invoice)
            {
            }
            field("Credit Memo"; "Credit Memo")
            {
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if "Document Type" in ["Document Type"::Invoice, "Document Type"::"Credit Memo"] then
            ControlVisible_G := true
        else
            ControlVisible_G := false;
    end;

    trigger OnOpenPage()
    begin
        // beterna KWE 02.12.19 OnInit() Trigger not available
        ControlVisible_G := true;
    end;

    var
        [InDataSet]
        ControlVisible_G: Boolean;
}
