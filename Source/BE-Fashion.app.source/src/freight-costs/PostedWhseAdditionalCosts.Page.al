/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5407699 "Posted Whse. Additional Costs"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Posted Whse. Additional Costs';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Posted Whse. Additional Costs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posted Warehouse Shipment No."; "Posted Warehouse Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Shipment No.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field(Resource; Resource)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Resource.';
                }
                field("Resource Description"; "Resource Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Resource Description.';
                }
                field("Is Freight"; "Is Freight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line is freight.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                }
                field("Warehouse Shipment No."; "Warehouse Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment No.';
                    Editable = false;
                }
                field("Quantity Invoiced"; "Quantity Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is already invoiced.';
                }
                field("Quantity in Invoice"; "Quantity in Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is alreade contained in an invoice.';
                }
                field("Complete in Invoice"; "Complete in Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the quantitity is completely included in invoices.';
                }
            }
        }
    }

    actions
    {
    }
}

