page 5079417 "BET FN MDE Whse Cor Selection"
{
    Caption = 'Warehouse Correction';
    PageType = CardPart;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            cuegroup(Control1)
            {
                ShowCaption = false;

                actions
                {
                    action("Warehouse Neg. Adjustment")
                    {
                        Caption = 'Warehouse Neg. Adjustment';
                        Image = TileRed;
                        ToolTip = 'Record a negative Warehouse adjustment (removal from inventory).';

                        trigger OnAction()
                        begin
                            OpenWarehouseCorrection(true);
                        end;
                    }
                    action("Warehouse Pos. Adjustment")
                    {
                        Caption = 'Warehouse Pos. Adjustment';
                        Image = TileGreen;
                        ToolTip = 'Record a positive Warehouse adjustment (addition to inventory).';

                        trigger OnAction()
                        begin
                            OpenWarehouseCorrection(false);
                        end;
                    }
                }
            }
        }
    }

    actions
    {
    }

    local procedure OpenWarehouseCorrection(NegativeAdjustment_P: Boolean)
    var
        WarehouseCor_LP: Page "BET FN MDE Warehouse Cor";
    begin
        WarehouseCor_LP.SetNegativeAdjustment(NegativeAdjustment_P);
        WarehouseCor_LP.Editable(true);
        WarehouseCor_LP.Run();
    end;
}