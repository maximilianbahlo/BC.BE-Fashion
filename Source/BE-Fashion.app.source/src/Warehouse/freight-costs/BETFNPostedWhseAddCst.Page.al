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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Posted Warehouse Shipment No."; Rec."Posted Warehouse Shipment No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Resource; Rec.Resource)
                {
                }
                field("Resource Description"; Rec."Resource Description")
                {
                }
                field("Is Freight"; Rec."Is Freight")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                    Editable = false;
                }
                field("Warehouse Shipment No."; Rec."Warehouse Shipment No.")
                {
                    Editable = false;
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                }
                field("Quantity in Invoice"; Rec."Quantity in Invoice")
                {
                }
                field("Complete in Invoice"; Rec."Complete in Invoice")
                {
                }
            }
        }
    }

    actions
    {
    }
}

