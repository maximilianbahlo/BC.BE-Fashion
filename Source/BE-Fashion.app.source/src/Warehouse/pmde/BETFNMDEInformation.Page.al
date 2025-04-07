/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407680 "BET FN MDE Information"
{
    Caption = 'MDE Information';
    DataCaptionExpression = DataCaptionExpr_G;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            cuegroup(Information)
            {
                Caption = 'Information';

                actions
                {
                    action(SKU)
                    {
                        Caption = 'SKU';
                        ToolTip = 'SKU';
                        RunObject = page "BET FN MDE SKU Information";
                        Image = TileCyan;
                    }
                    action(Bin)
                    {
                        Caption = 'Bin';
                        ToolTip = 'Bin';
                        RunObject = page "BET FN MDE Bin Information";
                        Image = TileTeal;
                    }
                    action("Pickung Carriages")
                    {
                        Caption = 'Pickung Carriages';
                        ToolTip = 'Pickung Carriages';
                        RunObject = page "BET FN MDE Picking Carrg Info";
                        Image = TileRed;
                    }
                    action("Whs.Ship / Pick Statitic")
                    {
                        Caption = 'Whs.Ship / Pick Statitic';
                        ToolTip = 'Whs.Ship / Pick Statitic';
                        RunObject = page "BET FN MDE Picking Stats Info";
                        Image = TileOrange;
                    }
                    action("Package Information")
                    {
                        Caption = 'Package Information';
                        ToolTip = 'Package Information.';
                        RunObject = page "BET FN MDE Package Information";
                        Image = TileGreen;
                    }
                    action("Session Information")
                    {
                        Caption = 'Session Information';
                        ToolTip = 'Session Information.';
                        Image = TileLemon;

                        trigger OnAction()
                        var
                            MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
                        begin
                            MDEGeneralMgt_LC.ShowSessionInformation();
                        end;
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        InformationLbl: Label 'Information';
    begin
        DataCaptionExpr_G := InformationLbl;
    end;

    var
        DataCaptionExpr_G: Text;
}

