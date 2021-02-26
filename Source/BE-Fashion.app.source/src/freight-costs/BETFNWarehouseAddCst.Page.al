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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Warehouse Shipment No."; Rec."Warehouse Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment No.';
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
                    Tooltip = 'Specifies the Is Freight.';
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
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Calculate Freight Costs")
            {
                ApplicationArea = All;
                Caption = 'Calculate Freight Costs';
                Tooltip = 'Calculate Freight Costs';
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

