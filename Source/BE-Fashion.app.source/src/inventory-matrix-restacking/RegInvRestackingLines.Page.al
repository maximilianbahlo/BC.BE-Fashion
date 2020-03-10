page 5407806 "Reg. Inv. Restacking Lines"
{
    Caption = 'Reg. Inv. Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Reg. Inv. Restacking Lines";
    SourceTableView = SORTING("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; "User ID")
                {
                }
                field("Registration No."; "Registration No.")
                {
                }
                field("Registration Date"; "Registration Date")
                {
                }
                field("Registration Time"; "Registration Time")
                {
                }
                field(Printed; Printed)
                {
                }
                field("First Printing Date"; "First Printing Date")
                {
                }
                field("First Printing Time"; "First Printing Time")
                {
                }
                field("From Location"; "From Location")
                {
                }
                field("To Location"; "To Location")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Vendor Item Form"; "Vendor Item Form")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Ident No."; "Ident No.")
                {
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Remaining Quantity"; "Remaining Quantity")
                {
                }
                field("Applies-to Entry"; "Applies-to Entry")
                {
                }
                field(Open; Open)
                {
                }
                field(Positive; Positive)
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action(Print)
            {
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "Inventory Matrix Restacking";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(false, "Registration No.", "Group No.");
                end;
            }
            action("Print (Mail)")
            {
                Caption = 'Print (Mail)';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "Inventory Matrix Restacking";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(true, "Registration No.", "Group No.");
                end;
            }
        }
    }
}

