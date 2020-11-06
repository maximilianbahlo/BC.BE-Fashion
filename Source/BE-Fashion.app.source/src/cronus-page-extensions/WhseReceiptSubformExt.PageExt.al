/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079240 "Whse. Receipt Subform Ext" extends "Whse. Receipt Subform"
{
    layout
    {
        addafter("Source No.")
        {
            field("Order No."; "Order No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order No.';
                Editable = false;
            }
            field("Order Line No."; "Order Line No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Line No.';
                Editable = false;
            }
        }

        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("Vendor Item No."; "Vendor Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Item No.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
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
        }

        addafter(Description)
        {
            field("Vendor Colour Code"; "Vendor Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Colour Code.';
            }
            field("Vendor Colour Description"; "Vendor Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Colour Description.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Qty. to Receive")
        {
            field("Change Outstanding Qty"; "Change Outstanding Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if outstanding quantity should be changed.';
            }
        }

        addafter("Qty. per Unit of Measure")
        {
            field("Qty. to Receive Part QM"; "Qty. to Receive Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Receive Part QM".';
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
                    ApplicationArea = All;
                    Caption = 'Enter Matrix';
                    Tooltip = 'Enter Matrix';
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
                    ApplicationArea = All;
                    Caption = 'Get items from order';
                    Tooltip = 'Get items from order';
                    Image = Item;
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
                    ApplicationArea = All;
                    Caption = 'Insert not ordered line';
                    Tooltip = 'Insert not ordered line';
                    Image = Insert;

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
