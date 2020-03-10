page 5079269 "Whse. Additional Costs"
{
    AutoSplitKey = true;
    Caption = 'Whse. Additional Costs';
    PageType = List;
    SourceTable = "Whse. Additional Costs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Warehouse Shipment No."; "Warehouse Shipment No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Resource; Resource)
                {
                }
                field("Resource Description"; "Resource Description")
                {
                }
                field("Is Freight"; "Is Freight")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Source Type"; "Source Type")
                {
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
                Caption = 'Calculate Freight Costs';
                Image = Costs;
                Visible = false;

                trigger OnAction()
                var
                    WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
                begin
                    //Zum Testen!!!
                    //Fkt. wird in C5763 aufgerufen
                    Clear(WhseFreightCostMgt_LC);
                    WhseFreightCostMgt_LC.CalculateFreightFromWhseDocument(Database::"Warehouse Shipment Header", "Warehouse Shipment No.");
                end;
            }
        }
    }
}

