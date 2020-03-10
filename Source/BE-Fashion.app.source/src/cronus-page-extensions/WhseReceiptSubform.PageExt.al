pageextension 5079240 "Whse. Receipt Subform Ext" extends "Whse. Receipt Subform"
{
    layout
    {
        addafter("Source No.")
        {
            field("Order No."; "Order No.")
            {
                Editable = false;
            }
            field("Order Line No."; "Order Line No.")
            {
                Editable = false;
            }
        }

        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
            field("Vendor Item No."; "Vendor Item No.")
            {
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
        }

        addafter(Description)
        {
            field("Vendor Colour Code"; "Vendor Colour Code")
            {
            }
            field("Vendor Colour Description"; "Vendor Colour Description")
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Qty. to Receive")
        {
            field("Change Outstanding Qty"; "Change Outstanding Qty")
            {
            }
        }

        addafter("Qty. per Unit of Measure")
        {
            field("Qty. to Receive Part QM"; "Qty. to Receive Part QM")
            {
                Visible = true;
            }
        }
    }

    actions
    {
        addfirst(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Image = "Action";
                action("Enter Matrix")
                {
                    Caption = 'Enter Matrix';
                    Image = CalculateLines;
                    ShortCutKey = 'Alt+F7';

                    trigger OnAction()
                    var
                        WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                    begin
                        WarehouseReceiptFunctions_LC.CallEnterMatrix_FN(Rec);
                    end;
                }
                action("Get items from order")
                {
                    Caption = 'Get items from order';
                    ShortCutKey = 'Shift+F11';

                    trigger OnAction()
                    var
                        WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                    begin
                        WarehouseReceiptFunctions_LC.GetOrderLinesFromReceiptLine_FN(Rec);

                        CurrPage.SaveRecord();
                        if FindLast() then;
                        CurrPage.Update(false);
                    end;
                }
                action("Insert not ordered line")
                {
                    Caption = 'Insert not ordered line';

                    trigger OnAction()
                    var
                        WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                    begin
                        WarehouseReceiptFunctions_LC.CallEnterNewSize_FN(Rec);
                    end;
                }
            }
        }
    }
}
