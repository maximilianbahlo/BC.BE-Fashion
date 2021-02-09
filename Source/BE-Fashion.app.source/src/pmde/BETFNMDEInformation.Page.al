/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407680 "BET FN MDE Information"
{
    Caption = 'MDE Information';
    DataCaptionExpression = DataCaptionExpr_G;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            cuegroup(Information)
            {
                Caption = 'Information';

                actions
                {
                    action(SKU)
                    {
                        ApplicationArea = All;
                        Caption = 'SKU';
                        Tooltip = 'SKU';
                        RunObject = Page "BET FN MDE SKU Information";
                    }
                    action(Bin)
                    {
                        ApplicationArea = All;
                        Caption = 'Bin';
                        Tooltip = 'Bin';
                        RunObject = Page "BET FN MDE Bin Information";
                    }
                    action("Pickung Carriages")
                    {
                        ApplicationArea = All;
                        Caption = 'Pickung Carriages';
                        Tooltip = 'Pickung Carriages';
                        RunObject = Page "BET FN MDE Picking Carrg Info";
                    }
                    action("Whs.Ship / Pick Statitic")
                    {
                        ApplicationArea = All;
                        Caption = 'Whs.Ship / Pick Statitic';
                        Tooltip = 'Whs.Ship / Pick Statitic';
                        RunObject = Page "BET FN MDE Picking Stats Info";
                    }
                    action("Paket Info")
                    {
                        ApplicationArea = All;
                        Caption = 'Paket Info';
                        Tooltip = 'Paket Info';
                        RunObject = Page "BET FN MDE Package Information";
                    }
                    action(Anmeldung)
                    {
                        ApplicationArea = All;
                        Caption = 'Anmeldung';
                        Tooltip = 'Anmeldung';

                        trigger OnAction()
                        var
                            MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
                        begin
                            MDEGeneralMgt_LC.ShowSessionInformation;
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
        Text001_L: Label 'Information';
    begin
        DataCaptionExpr_G := Text001_L;
    end;

    var
        DataCaptionExpr_G: Text;
}

