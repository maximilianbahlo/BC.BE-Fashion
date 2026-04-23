/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407689 "BET FN MDE Whse Pick Activs"
{
    Caption = 'Warehouse Pick';
    DataCaptionExpression = DataCapExLbl;
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "BET FN MDE Cue";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Control5079208)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48730. Pending removal - Reason (30.0)';
                ObsoleteTag = '28.0';
                Visible = false;
                ShowCaption = false;
                cuegroup(Single)
                {
                    Caption = 'Single';
                    field("Whse. Single Picks (unsigned)"; Rec."Whse. Single Picks (unsigned)")
                    {
                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"Single Order");
                            CurrPage.Update();
                        end;
                    }
                    field("Whse. Single Picks (assigned)"; Rec."Whse. Single Picks (assigned)")
                    {
                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, CopyStr(UserId(), 1, 50), false, Enum::"BET FN Picking Type"::"Single Order");
                            CurrPage.Update();
                        end;
                    }
                }
                cuegroup(Multi)
                {
                    Caption = 'Multi';
                    field("Whse. Multi Picks (unsigned)"; Rec."Whse. Multi Picks (unsigned)")
                    {
                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"Multi Order");
                            CurrPage.Update();
                        end;
                    }
                    field("Whse. Multi Picks (assigned)"; Rec."Whse. Multi Picks (assigned)")
                    {
                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, CopyStr(UserId(), 1, 50), false, Enum::"BET FN Picking Type"::"Multi Order");
                            CurrPage.Update();
                        end;
                    }
                }
                cuegroup("Ein Artikel")
                {
                    Caption = 'One Item';
                    field("Whse.OneItemPicks (unsigned)"; Rec."Whse.OneItemPicks (unsigned)")
                    {
                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"One Item Order");
                            CurrPage.Update();
                        end;
                    }
                    field("Whse.OneItem Picks (assigned)"; Rec."Whse.OneItem Picks (assigned)")
                    {
                        trigger OnDrillDown()
                        begin
                            MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, CopyStr(UserId(), 1, 50), false, Enum::"BET FN Picking Type"::"One Item Order");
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
                        action("Picking Single Orders")
                        {
                            Caption = 'Picking';
                            ToolTip = 'Picking.';
                            RunObject = page "BET FN MDE Pick Whse Activity";
                            RunPageMode = View;
                            Image = TileBlue;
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



            cuegroup(MDESingle)
            {
                Caption = 'Single';
                field("MDE Whse. Single Picks (unsigned)"; Rec."Whse. Single Picks (unsigned)")
                {
                    trigger OnDrillDown()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"Single Order");
                        CurrPage.Update();
                    end;
                }
                field("MDE Whse. Single Picks (assigned)"; Rec."Whse. Single Picks (assigned)")
                {
                    trigger OnDrillDown()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, CopyStr(UserId(), 1, 50), false, Enum::"BET FN Picking Type"::"Single Order");
                        CurrPage.Update();
                    end;
                }
            }
            cuegroup(MDEMulti)
            {
                Caption = 'Multi';
                field("MDE Whse. Multi Picks (unsigned)"; Rec."Whse. Multi Picks (unsigned)")
                {
                    trigger OnDrillDown()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"Multi Order");
                        CurrPage.Update();
                    end;
                }
                field("MDE Whse. Multi Picks (assigned)"; Rec."Whse. Multi Picks (assigned)")
                {
                    trigger OnDrillDown()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, CopyStr(UserId(), 1, 50), false, Enum::"BET FN Picking Type"::"Multi Order");
                        CurrPage.Update();
                    end;
                }
            }
            cuegroup(MDEOneItem)
            {
                Caption = 'One Item';
                field("MDE Whse. One Item Picks (unsigned)"; Rec."Whse.OneItemPicks (unsigned)")
                {
                    trigger OnDrillDown()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, '', true, Enum::"BET FN Picking Type"::"One Item Order");
                        CurrPage.Update();
                    end;
                }
                field("MDE Whse. One Item Picks (assigned)"; Rec."Whse.OneItem Picks (assigned)")
                {
                    trigger OnDrillDown()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehousePicks(LocationCode_G, CopyStr(UserId(), 1, 50), false, Enum::"BET FN Picking Type"::"One Item Order");
                        CurrPage.Update();
                    end;
                }
            }
            cuegroup(MDEStart)
            {
                Caption = 'Start';
                ShowCaption = false;

                actions
                {
                    action("MDE Picking Single Orders")
                    {
                        Caption = 'Picking';
                        ToolTip = 'Picking.';
                        RunObject = page "BET FN MDE Pick Whse Activity";
                        RunPageMode = View;
                        Image = TileBlue;
                    }
                    action("MDE Picking Multi Orders")
                    {
                        Caption = 'Multi';
                        ToolTip = 'Multi.';
                        RunObject = page "BET FN MDE Multi Ord WhseActiv";
                        RunPageMode = View;
                        Image = TileGreen;
                    }
                    action("MDE Picking One Item Orders")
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
        DataCapExLbl: Label 'Pick Activities';
}

