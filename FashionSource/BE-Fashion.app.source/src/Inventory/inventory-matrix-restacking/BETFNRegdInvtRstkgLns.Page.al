/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407806 "BET FN Regd Invt Rstkg Lns"
{
    AccessByPermission = tabledata "BET FN Regd Invt Rstkg Lns" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Reg. Inv. Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Regd Invt Rstkg Lns";
    SourceTableView = sorting("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                }
                field("Registration No."; Rec."Registration No.")
                {
                }
                field("Registration Date"; Rec."Registration Date")
                {
                }
                field("Registration Time"; Rec."Registration Time")
                {
                }
                field(Printed; Rec.Printed)
                {
                }
                field("First Printing Date"; Rec."First Printing Date")
                {
                }
                field("First Printing Time"; Rec."First Printing Time")
                {
                }
                field("From Location"; Rec."From Location")
                {
                }
                field("To Location"; Rec."To Location")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Vendor Item Form"; Rec."Vendor Item Form")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Ident No."; Rec."Ident No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                }
                field("Applies-to Entry"; Rec."Applies-to Entry")
                {
                }
                field(Open; Rec.Open)
                {
                }
                field(Positive; Rec.Positive)
                {
                }
                field("Entry No."; Rec."Entry No.")
                {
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

