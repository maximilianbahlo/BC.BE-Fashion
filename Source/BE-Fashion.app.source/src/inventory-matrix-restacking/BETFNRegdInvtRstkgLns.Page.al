/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407806 "BET FN Regd Invt Rstkg Lns"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Reg. Inv. Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Regd Invt Rstkg Lns";
    SourceTableView = sorting("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                }
                field("Registration No."; Rec."Registration No.")
                {
                    ToolTip = 'Specifies the Registration No.';
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ToolTip = 'Specifies the Registration Date.';
                }
                field("Registration Time"; Rec."Registration Time")
                {
                    ToolTip = 'Specifies the Registration Time.';
                }
                field(Printed; Rec.Printed)
                {
                    ToolTip = 'Specifies if the line was printed.';
                }
                field("First Printing Date"; Rec."First Printing Date")
                {
                    ToolTip = 'Specifies the First Printing Date.';
                }
                field("First Printing Time"; Rec."First Printing Time")
                {
                    ToolTip = 'Specifies the First Printing Time.';
                }
                field("From Location"; Rec."From Location")
                {
                    ToolTip = 'Specifies the From-Location Code.';
                }
                field("To Location"; Rec."To Location")
                {
                    ToolTip = 'Specifies the To-Location Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Vendor Item Form"; Rec."Vendor Item Form")
                {
                    ToolTip = 'Specifies the Vendor Item Form.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Ident No."; Rec."Ident No.")
                {
                    ToolTip = 'Specifies the Ident No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ToolTip = 'Specifies the Remaining Quantity.';
                }
                field("Applies-to Entry"; Rec."Applies-to Entry")
                {
                    ToolTip = 'Specifies the Applies-to Entry No.';
                }
                field(Open; Rec.Open)
                {
                    ToolTip = 'Specifies if the entry is open.';
                }
                field(Positive; Rec.Positive)
                {
                    ToolTip = 'Specifies if the entry is positive.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(Print)
            {
                Caption = 'Print';
                ToolTip = 'Print';
                Image = Print;

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "BET FN Inventory Matrix Rstkg";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(false, Rec."Registration No.", Rec."Group No.");
                end;
            }
            action("Print (Mail)")
            {
                Caption = 'Print (Mail)';
                ToolTip = 'Print (Mail)';
                Image = Print;

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "BET FN Inventory Matrix Rstkg";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(true, Rec."Registration No.", Rec."Group No.");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(Print_Promoted; Print)
                {
                }
                actionref("Print (Mail)_Promoted"; "Print (Mail)")
                {
                }
            }
        }
    }
}

