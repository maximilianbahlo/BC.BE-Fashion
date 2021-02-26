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
    SourceTableView = SORTING("From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("From Location"; Rec."From Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Location.';
                }
                field("To Location"; Rec."To Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To Location.';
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
                    Tooltip = 'Specifies the Variant Code.';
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
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
            }
        }
    }

    actions
    {
    }
}

