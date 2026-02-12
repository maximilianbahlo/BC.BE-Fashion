/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5079269 "BET FN Warehouse Add Cst"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Whse. Additional Costs';
    PageType = List;
    SourceTable = "BET FN Warehouse Add Cst";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Warehouse Shipment No."; Rec."Warehouse Shipment No.")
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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate Freight Costs")
            {
                Caption = 'Calculate Freight Costs';
                ToolTip = 'Calculate Freight Costs';
                Image = Costs;
                Visible = false;

                trigger OnAction()
                var
                    WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
                begin
                    //Zum Testen!!!
                    //Fkt. wird in C5763 aufgerufen
                    Clear(WhseFreightCostMgt_LC);
                    WhseFreightCostMgt_LC.CalculateFreightFromWhseDocument(Database::"Warehouse Shipment Header", Rec."Warehouse Shipment No.");
                end;
            }
        }
    }
}

