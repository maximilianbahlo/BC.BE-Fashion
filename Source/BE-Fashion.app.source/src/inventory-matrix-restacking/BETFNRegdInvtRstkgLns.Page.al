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
    SourceTableView = SORTING("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Registration No."; Rec."Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registration No.';
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registration Date.';
                }
                field("Registration Time"; Rec."Registration Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registration Time.';
                }
                field(Printed; Rec.Printed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line was printed.';
                }
                field("First Printing Date"; Rec."First Printing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Printing Date.';
                }
                field("First Printing Time"; Rec."First Printing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Printing Time.';
                }
                field("From Location"; Rec."From Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From-Location Code.';
                }
                field("To Location"; Rec."To Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To-Location Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Vendor Item Form"; Rec."Vendor Item Form")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Form.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Ident No."; Rec."Ident No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remaining Quantity.';
                }
                field("Applies-to Entry"; Rec."Applies-to Entry")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies-to Entry No.';
                }
                field(Open; Rec.Open)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is open.';
                }
                field(Positive; Rec.Positive)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is positive.';
                }
                field("Entry No."; Rec."Entry No.")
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

                trigger OnAction()
                var
                    InvRestackingLine_LT: Record "BET FN Inventory Matrix Rstkg";
                begin
                    InvRestackingLine_LT.PrintRegInventoryMatrix(false, Rec."Registration No.", Rec."Group No.");
                end;
            }
            action("Print (Mail)")
            {
                ApplicationArea = All;
                Caption = 'Print (Mail)';
                Tooltip = 'Print (Mail)';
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

