/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407689 "BET FN MDE Whse Pick Activs"
{
    Caption = 'Warehouse Pick';
    Editable = false;
    SourceTable = "BET FN MDE Cue";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Control5079208)
            {
                ShowCaption = false;
                cuegroup(Single)
                {
                    Caption = 'Single';
                    field("Whse. Single Picks (unsigned)"; Rec."Whse. Single Picks (unsigned)")
                    {
                        ToolTip = 'Specifies the Picking Documents for Single Orders, which are unsigned.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"Single Order");
                            CurrPage.Update();
                        end;
                    }
                    field("Whse. Single Picks (assigned)"; Rec."Whse. Single Picks (assigned)")
                    {
                        ToolTip = 'Specifies the Picking Documents for Single Orders, which are signed.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, UserId(), false, Enum::"BET FN Picking Type"::"Single Order");
                            CurrPage.Update();
                        end;
                    }
                }
                cuegroup(Multi)
                {
                    Caption = 'Multi';
                    field("Whse. Multi Picks (unsigned)"; Rec."Whse. Multi Picks (unsigned)")
                    {
                        ToolTip = 'Specifies the Picking Documents for Multi Orders, which are unsigned.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"Multi Order");
                            CurrPage.Update();
                        end;
                    }
                    field("Whse. Multi Picks (assigned)"; Rec."Whse. Multi Picks (assigned)")
                    {
                        ToolTip = 'Specifies the Picking Documents for Multi Orders, which are signed.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, UserId(), false, Enum::"BET FN Picking Type"::"Multi Order");
                            CurrPage.Update();
                        end;
                    }
                }
                cuegroup("Ein Artikel")
                {
                    Caption = 'Multi';
                    field("Whse.OneItemPicks (unsigned)"; Rec."Whse.OneItemPicks (unsigned)")
                    {
                        ToolTip = 'Specifies the Picking Documents for One Item Orders, which are unsigned.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"One Item Order");
                            CurrPage.Update();
                        end;
                    }
                    field("Whse.OneItem Picks (assigned)"; Rec."Whse.OneItem Picks (assigned)")
                    {
                        ToolTip = 'Specifies the Picking Documents for One Item Orders, which are signed.';

                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, UserId(), false, Enum::"BET FN Picking Type"::"One Item Order");
                            CurrPage.Update();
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
                            Caption = 'Picking';
                            RunObject = page "BET FN MDE Pick Whse Activity";
                            RunPageMode = View;
                            ToolTip = 'Start the Picking Process for Single Orders.';
                            Image = TileBlue;
                            ObsoleteState = Pending;
                            ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Picking Single Orders';
                            ObsoleteTag = '21.4';
                            Visible = false;
                            Enabled = false;
                        }
                        action("Picking Single Orders")
                        {
                            Caption = 'Picking';
                            ToolTip = 'Picking.';
                            RunObject = page "BET FN MDE Pick Whse Activity";
                            RunPageMode = View;
                            Image = TileBlue;
                        }
                        action(Action5079212)
                        {
                            Caption = 'Multi';
                            RunObject = page "BET FN MDE Multi Ord WhseActiv";
                            RunPageMode = View;
                            ToolTip = 'Start the Picking Process for Multi Orders.';
                            Image = TileGreen;
                            ObsoleteState = Pending;
                            ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Picking Multi Orders';
                            ObsoleteTag = '21.4';
                            Visible = false;
                            Enabled = false;
                        }
                        action("Picking Multi Orders")
                        {
                            Caption = 'Multi';
                            ToolTip = 'Multi.';
                            RunObject = page "BET FN MDE Multi Ord WhseActiv";
                            RunPageMode = View;
                            Image = TileGreen;
                        }
                        action("One Item")
                        {
                            Caption = 'One Item';
                            RunObject = page "BET FN MDE One Item WhseActivs";
                            RunPageMode = View;
                            ToolTip = 'Start the Picking Process for One Item Orders.';
                            Image = TileYellow;
                        }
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
                ToolTip = 'Picking';
                Image = FaultDefault;
                RunObject = page "BET FN MDE Pick Whse Activity";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Picking_Promoted; Picking)
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        if not Rec.Get() then
            Rec.Insert();
    end;

    trigger OnOpenPage()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        LocationCode_G := MDEGeneralMgt_LC.GetUserLocation();
        Rec.SetFilter("Location Filter", LocationCode_G);
        Rec.SetFilter("User Filter", UserId());
    end;

    var
        MDEPickWhseMgt_GC: Codeunit "BET FN MDE Pick Whse Mgt";
        LocationCode_G: Code[10];
}

