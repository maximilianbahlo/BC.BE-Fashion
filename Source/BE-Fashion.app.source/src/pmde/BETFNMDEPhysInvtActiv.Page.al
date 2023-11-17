/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407707 "BET FN MDE Phys Invt Activ"
{
    Caption = 'Phys. Inventory';
    DataCaptionExpression = PhysInvtLbl;
    Editable = false;
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            cuegroup(Control5079208)
            {
                ShowCaption = false;

                actions
                {
                    action("Phys. Inventory Recording")
                    {
                        Caption = 'Phys. Inventory Recording';
                        RunObject = page "BET FN MDE Phys Inventory Rcdg";
                        RunPageMode = Edit;
                        ToolTip = 'Start the Inventory Recording Proccess without Bin.';
                        Image = TileReport;
                    }
                    action("Warehouse Phys. Inventory")
                    {
                        Caption = 'Warehouse Phys. Inventory';
                        RunObject = page "BET FN MDE Phys Inventory Bin";
                        RunPageMode = Edit;
                        ToolTip = 'Starts a Warehouse Bin Inventory.';
                        Image = TileReport;
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Picking)
            {
                Caption = 'Picking';
                ToolTip = 'Specifies the Picking.';
                Image = FaultDefault;
                RunObject = page "BET FN MDE Pick Whse Activity";
                Visible = false;
                Enabled = false;
                Promoted = true;
                PromotedCategory = Process;
                ObsoleteState = Pending;
                ObsoleteReason = '#21336 Pending removal - field will be removed in future updates';
                ObsoleteTag = '21.3';
            }
        }
    }


    var
        PhysInvtLbl: Label 'Phys. Inventory';
}

