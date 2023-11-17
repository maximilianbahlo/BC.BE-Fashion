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
                    action("Paket Info")
                    {
                        Caption = 'Paket Info';
                        ToolTip = 'Paket Info';
                        RunObject = page "BET FN MDE Package Information";
                        Image = TileGreen;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Package Information';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                    }
                    action("Package Information")
                    {
                        Caption = 'Package Information';
                        ToolTip = 'Package Information.';
                        RunObject = page "BET FN MDE Package Information";
                        Image = TileGreen;
                    }
                    action(Anmeldung)
                    {
                        Caption = 'Anmeldung';
                        ToolTip = 'Anmeldung';
                        Image = TileLemon;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Session Information';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        var
                            MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
                        begin
                            MDEGeneralMgt_LC.ShowSessionInformation();
                        end;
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

