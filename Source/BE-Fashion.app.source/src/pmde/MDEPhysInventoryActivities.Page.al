/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407707 "MDE Phys. Inventory Activities"
{
    Caption = 'Phys. Inventory';
    DataCaptionExpression = Text001_G;
    Editable = false;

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
                        RunObject = Page "MDE Phys. Inventory Recording";
                        RunPageMode = View;
                        ToolTip = 'Start the Inventory Recording Proccess without Bin.';
                    }
                    action("Warehouse Phys. Inventory")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Phys. Inventory';
                        RunObject = Page "MDE Phys. Inventory Bin";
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
                RunObject = Page "MDE Pick Whse. Activity";
            }
        }
    }

    trigger OnOpenPage()
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
    end;

    var
        Text001_G: Label 'Phys. Inventory';
}

