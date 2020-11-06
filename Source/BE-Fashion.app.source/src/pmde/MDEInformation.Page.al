/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407680 "MDE Information"
{
    Caption = 'MDE Information';
    DataCaptionExpression = DataCaptionExpr_G;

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
                        RunObject = Page "MDE SKU Information";
                    }
                    action(Bin)
                    {
                        ApplicationArea = All;
                        Caption = 'Bin';
                        Tooltip = 'Bin';
                        RunObject = Page "MDE Bin Information";
                    }
                    action("Pickung Carriages")
                    {
                        ApplicationArea = All;
                        Caption = 'Pickung Carriages';
                        Tooltip = 'Pickung Carriages';
                        RunObject = Page "MDE PickingCarriageInformation";
                    }
                    action("Whs.Ship / Pick Statitic")
                    {
                        ApplicationArea = All;
                        Caption = 'Whs.Ship / Pick Statitic';
                        Tooltip = 'Whs.Ship / Pick Statitic';
                        RunObject = Page "MDE Picking Statistic Inform.";
                    }
                    action("Paket Info")
                    {
                        ApplicationArea = All;
                        Caption = 'Paket Info';
                        Tooltip = 'Paket Info';
                        RunObject = Page "MDE Package Information";
                    }
                    action(Anmeldung)
                    {
                        ApplicationArea = All;
                        Caption = 'Anmeldung';
                        Tooltip = 'Anmeldung';

                        trigger OnAction()
                        var
                            MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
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

