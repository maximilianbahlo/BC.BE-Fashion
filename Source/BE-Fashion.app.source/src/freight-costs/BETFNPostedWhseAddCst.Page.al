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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posted Warehouse Shipment No."; Rec."Posted Warehouse Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Shipment No.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field(Resource; Rec.Resource)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Resource.';
                }
                field("Resource Description"; Rec."Resource Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Resource Description.';
                }
                field("Is Freight"; Rec."Is Freight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line is freight.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                }
                field("Warehouse Shipment No."; Rec."Warehouse Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment No.';
                    Editable = false;
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is already invoiced.';
                }
                field("Quantity in Invoice"; Rec."Quantity in Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is alreade contained in an invoice.';
                }
                field("Complete in Invoice"; Rec."Complete in Invoice")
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

