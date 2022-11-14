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
                        RunPageMode = Edit;
                        ToolTip = 'Start the Inventory Recording Proccess without Bin.';
                        Image = TileReport;
                    }
                    action("Warehouse Phys. Inventory")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Phys. Inventory';
                        RunObject = Page "BET FN MDE Phys Inventory Bin";
                        RunPageMode = Edit;
                        ToolTip = 'Starts a Warehouse Bin Inventory.';
                        Image = TileReport;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
    end;

    var
        PhysInvtLbl: Label 'Phys. Inventory';
}

