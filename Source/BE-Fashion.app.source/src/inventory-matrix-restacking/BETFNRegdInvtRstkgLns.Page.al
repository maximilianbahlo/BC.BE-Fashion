/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407806 "BET FN Regd Invt Rstkg Lns"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Reg. Inv. Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Regd Invt Rstkg Lns";
    SourceTableView = SORTING("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Registration No."; "Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registration No.';
                }
                field("Registration Date"; "Registration Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registration Date.';
                }
                field("Registration Time"; "Registration Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registration Time.';
                }
                field(Printed; Printed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line was printed.';
                }
                field("First Printing Date"; "First Printing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Printing Date.';
                }
                field("First Printing Time"; "First Printing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Printing Time.';
                }
                field("From Location"; "From Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From-Location Code.';
                }
                field("To Location"; "To Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To-Location Code.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Vendor Item Form"; "Vendor Item Form")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Form.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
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
                field("Ident No."; "Ident No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Remaining Quantity"; "Remaining Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remaining Quantity.';
                }
                field("Applies-to Entry"; "Applies-to Entry")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies-to Entry No.';
                }
                field(Open; Open)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is open.';
                }
                field(Positive; Positive)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is positive.';
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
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
                ApplicationArea = All;
                Caption = 'Print';
                Tooltip = 'Print';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "BET FN Inventory Matrix Rstkg";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(false, "Registration No.", "Group No.");
                end;
            }
            action("Print (Mail)")
            {
                ApplicationArea = All;
                Caption = 'Print (Mail)';
                Tooltip = 'Print (Mail)';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "BET FN Inventory Matrix Rstkg";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(true, "Registration No.", "Group No.");
                end;
            }
        }
    }
}

