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
    Extensible = true;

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
    }


    var
        PhysInvtLbl: Label 'Phys. Inventory';
}

