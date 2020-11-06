/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407805 "Inventory Restacking Lines"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Inventory Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Inventory Restacking Lines";
    SourceTableView = SORTING("From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("From Location"; "From Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Location.';
                }
                field("To Location"; "To Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To Location.';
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
                    Tooltip = 'Specifies the Variant Code.';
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
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; "Creation Time")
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

