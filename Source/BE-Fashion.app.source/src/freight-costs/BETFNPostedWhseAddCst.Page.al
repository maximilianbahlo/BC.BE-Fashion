/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5407699 "BET FN Posted Whse Add Cst"
{
    ApplicationArea = All;
    UsageCategory = History;
    AutoSplitKey = true;
    Caption = 'Posted Whse. Additional Costs';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = "BET FN Posted Whse Add Cst";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Posted Warehouse Shipment No."; Rec."Posted Warehouse Shipment No.")
                {
                    ToolTip = 'Specifies the Posted Warehouse Shipment No.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field(Resource; Rec.Resource)
                {
                    ToolTip = 'Specifies the Resource.';
                }
                field("Resource Description"; Rec."Resource Description")
                {
                    ToolTip = 'Specifies the Resource Description.';
                }
                field("Is Freight"; Rec."Is Freight")
                {
                    ToolTip = 'Specifies if the line is freight.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                    Editable = false;
                }
                field("Warehouse Shipment No."; Rec."Warehouse Shipment No.")
                {
                    ToolTip = 'Specifies the Warehouse Shipment No.';
                    Editable = false;
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                    ToolTip = 'Specifies the quantity that is already invoiced.';
                }
                field("Quantity in Invoice"; Rec."Quantity in Invoice")
                {
                    ToolTip = 'Specifies the quantity that is alreade contained in an invoice.';
                }
                field("Complete in Invoice"; Rec."Complete in Invoice")
                {
                    ToolTip = 'Specifies if the quantitity is completely included in invoices.';
                }
            }
        }
    }

    actions
    {
    }
}

