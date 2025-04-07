/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407805 "BET FN Inventory Rstkg Lns"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Inventory Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Inventory Rstkg Lns";
    SourceTableView = sorting("From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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
                field("Line No."; Rec."Line No.")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Creation Time"; Rec."Creation Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

