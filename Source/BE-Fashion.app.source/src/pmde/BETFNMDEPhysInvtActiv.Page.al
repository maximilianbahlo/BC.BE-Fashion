/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407707 "BET FN MDE Phys Invt Activ"
{
    Caption = 'Phys. Inventory';
    DataCaptionExpression = Text001_G;
    Editable = false;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            cuegroup(Control5079208)
            {
                ShowCaption = false;

                actions
                {
                    action("Phys. Inventory Recording")
                    {
                        ApplicationArea = All;
                        Caption = 'Phys. Inventory Recording';
                        RunObject = Page "BET FN MDE Phys Inventory Rcdg";
                        RunPageMode = View;
                        ToolTip = 'Start the Inventory Recording Proccess without Bin.';
                    }
                    action("Warehouse Phys. Inventory")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Phys. Inventory';
                        RunObject = Page "BET FN MDE Phys Inventory Bin";
                        RunPageMode = View;
                        ToolTip = 'Starts a Warehouse Bin Inventory.';
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Picking)
            {
                ApplicationArea = All;
                Caption = 'Picking';
                Image = FaultDefault;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN MDE Pick Whse Activity";
            }
        }
    }

    trigger OnOpenPage()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
    end;

    var
        Text001_G: Label 'Phys. Inventory';
}

