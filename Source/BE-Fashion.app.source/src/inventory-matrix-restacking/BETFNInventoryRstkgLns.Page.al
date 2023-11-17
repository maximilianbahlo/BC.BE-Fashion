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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("From Location"; Rec."From Location")
                {
                    ToolTip = 'Specifies the From Location.';
                }
                field("To Location"; Rec."To Location")
                {
                    ToolTip = 'Specifies the To Location.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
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
                    ToolTip = 'Specifies the Variant Code.';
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
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                }
            }
        }
    }

    actions
    {
    }
}

