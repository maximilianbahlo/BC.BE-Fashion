/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407689 "MDE Warehouse Pick Activities"
{
    Caption = 'Warehouse Pick';
    DataCaptionExpression = Text001_G;
    Editable = false;
    SourceTable = "MDE Cue";

    layout
    {
        area(content)
        {
            group(Control5079208)
            {
                ShowCaption = false;
                cuegroup(Single)
                {
                    Caption = 'Single';
                    field("Whse. Single Picks (unsigned)"; "Whse. Single Picks (unsigned)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Picking Documents for Single Orders, which are unsigned.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, 0);
                            CurrPage.Update;
                        end;
                    }
                    field("Whse. Single Picks (assigned)"; "Whse. Single Picks (assigned)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Picking Documents for Single Orders, which are signed.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, UserId, false, 0);
                            CurrPage.Update;
                        end;
                    }
                }
                cuegroup(Multi)
                {
                    Caption = 'Multi';
                    field("Whse. Multi Picks (unsigned)"; "Whse. Multi Picks (unsigned)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Picking Documents for Multi Orders, which are unsigned.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, 1);
                            CurrPage.Update;
                        end;
                    }
                    field("Whse. Multi Picks (assigned)"; "Whse. Multi Picks (assigned)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Picking Documents for Multi Orders, which are signed.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, UserId, false, 1);
                            CurrPage.Update;
                        end;
                    }
                }
                cuegroup("Ein Artikel")
                {
                    Caption = 'Multi';
                    field("Whse.OneItemPicks (unsigned)"; "Whse.OneItemPicks (unsigned)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Picking Documents for One Ite Orders, which are unsigned.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, 2);
                            CurrPage.Update;
                        end;
                    }
                    field("Whse.OneItem Picks (assigned)"; "Whse.OneItem Picks (assigned)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Picking Documents for One Ite Orders, which are signed.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, UserId, false, 2);
                            CurrPage.Update;
                        end;
                    }
                }
                cuegroup(Start)
                {
                    Caption = 'Start';
                    ShowCaption = false;

                    actions
                    {
                        action(Action5079210)
                        {
                            ApplicationArea = All;
                            Caption = 'Picking';
                            RunObject = Page "MDE Pick Whse. Activity";
                            RunPageMode = View;
                            ToolTip = 'Start the Picking Process for Single Orders.';
                        }
                        action(Action5079212)
                        {
                            ApplicationArea = All;
                            Caption = 'Multi';
                            RunObject = Page "MDE Multi Order Whse. Activity";
                            RunPageMode = View;
                            ToolTip = 'Start the Picking Process for Multi Orders.';
                        }
                        action("One Item")
                        {
                            ApplicationArea = All;
                            Caption = 'One Item';
                            RunObject = Page "MDE One Item Whse. Activities";
                            RunPageMode = View;
                            ToolTip = 'Start the Picking Process for One Item Orders.';
                        }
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
                Tooltip = 'Picking';
                Image = FaultDefault;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "MDE Pick Whse. Activity";
            }
        }
    }

    trigger OnInit()
    begin
        if not Get then
            Insert();
    end;

    trigger OnOpenPage()
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
        LocationCode_G := MDEGeneralMgt_LC.GetUserLocation();
        SetFilter("Location Filter", LocationCode_G);
        SetFilter("User Filter", UserId);
    end;

    var
        Text001_G: Label 'Warehouse Pick';
        MDEPickWhseMgt_GC: Codeunit "MDE Pick Whse. Mgt.";
        LocationCode_G: Code[10];
}

