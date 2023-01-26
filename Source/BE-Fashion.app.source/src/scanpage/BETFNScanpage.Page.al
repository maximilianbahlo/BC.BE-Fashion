/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407507 "BET FN Scanpage"
{
    ApplicationArea = All;
    Caption = 'Scanpage';
    Editable = false;
    // PageType = Worksheet;
    PageType = Card;
    SourceTable = "Company Information";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(Control5079213)
            {
                ShowCaption = false;
                group(Control5079212)
                {
                    ShowCaption = false;
                    label("The following scan functions are available:")
                    {
                        ApplicationArea = All;
                        Caption = 'The following scan functions are available:';
                        Editable = false;
                        Enabled = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    label("- Control scanning in packages of goods issue")
                    {
                        ApplicationArea = All;
                        Caption = '- Control scanning in packages of goods issue';
                    }
                    label(" - Repack Multi Order")
                    {
                        ApplicationArea = All;
                        Caption = ' - Repack Multi Order';
                    }
                    label(" - Repack One Item Orders")
                    {
                        ApplicationArea = All;
                        Caption = ' - Repack One Item Orders';
                    }
                    label("- Create package for goods issue")
                    {
                        ApplicationArea = All;
                        Caption = '- Create package for goods issue';
                        Enabled = false;
                        StyleExpr = true;
                    }
                    label("- Unpack from package")
                    {
                        ApplicationArea = All;
                        Caption = '- Unpack from package';
                    }
                    label("- Weigh the package")
                    {
                        ApplicationArea = All;
                        Caption = '- Weigh the package';
                    }
                    label("- Scan Tracking")
                    {
                        ApplicationArea = All;
                        Caption = '- Scan Tracking';
                    }
                    label("- Package Statistic")
                    {
                        ApplicationArea = All;
                        Caption = '- Package Statistic';
                    }
                    label("- Warehouse Shipment Statistic")
                    {
                        ApplicationArea = All;
                        Caption = '- Warehouse Shipment Statistic';
                    }
                    label("- Post Warehouse Shipment")
                    {
                        ApplicationArea = All;
                        Caption = '- Post Warehouse Shipment';
                    }
                }
                group(Control5079202)
                {
                    ShowCaption = false;
                    field(Picture; Rec.Picture)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Picture.';
                        Editable = false;
                        ShowCaption = false;
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ControlScan_N)
            {
                ApplicationArea = All;
                Caption = 'Main Scanpage';
                Tooltip = 'Main Scanpage';
                Image = BarCode;

                trigger OnAction()
                var
                    BETFNScanpageControlScng: Page "BET FN Scanpage Control Scng";
                begin
                    BETFNScanpageControlScng.Run();
                end;
            }
            action(CreatePackage_N)
            {
                ApplicationArea = All;
                Caption = '&Create Package';
                Tooltip = '&Create Package';
                Image = NewItem;

                trigger OnAction()
                var
                    BETFNScanpageCreatePackage: Page "BET FN Scanpage Create Package";
                begin
                    BETFNScanpageCreatePackage.Run();
                end;
            }
            action(RetoureScan_N)
            {
                ApplicationArea = All;
                Caption = '&Retoure Scanning';
                Tooltip = '&Retoure Scanning';
                Image = Delete;

                trigger OnAction()
                var
                    BETFNScanpageReturnScng: Page "BET FN Scanpage Return Scng";
                begin
                    BETFNScanpageReturnScng.Run();
                end;
            }
            action(PackageWeighing_N)
            {
                ApplicationArea = All;
                Caption = '&Weighing Package';
                Tooltip = '&Weighing Package';
                Image = Balance;

                trigger OnAction()
                var
                    BETFNScanpagePackageWeight: Page "BET FN Scanpage Package Weight";
                begin
                    BETFNScanpagePackageWeight.Run();
                end;
            }
            action(PackageTracking_N)
            {
                ApplicationArea = All;
                Caption = 'Scan &Tracking';
                Tooltip = 'Scan &Tracking';
                Image = Track;

                trigger OnAction()
                var
                    BETFNScanpagePackageTrkg: Page "BET FN Scanpage Package Trkg";
                begin
                    BETFNScanpagePackageTrkg.Run();
                end;
            }
            #region [pmde]
            action("Repack &Container to Package")
            {
                Caption = 'Repack &Container to Package';
                ToolTip = 'Repack &Container to Package.';
                Image = PickLines;
                ApplicationArea = All;

                trigger OnAction()
                var
                    BETFNScnpRepackMultiOrder: Page "BET FN Scnp Repack Multi Order";
                begin
                    BETFNScnpRepackMultiOrder.Run();
                end;
            }
            action("Repack &One Item Orders")
            {
                Caption = 'Repack &One Item Orders';
                ToolTip = 'Repack &One Item Orders.';
                Image = PickWorksheet;
                ApplicationArea = All;

                trigger OnAction()
                var
                    BETFNScnpRepackOneItemOrd: Page "BET FN Scnp Repack One ItemOrd";
                begin
                    BETFNScnpRepackOneItemOrd.Run();
                end;
            }
            #endregion [pmde]
            action(PStatistic_N)
            {
                ApplicationArea = All;
                Caption = '&Pack. Statistic';
                Tooltip = '&Pack. Statistic';
                Image = Statistics;

                trigger OnAction()
                var
                    BETFNScanpagePackageStats: Page "BET FN Scanpage Package Stats";
                begin
                    BETFNScanpagePackageStats.Run();
                end;
            }
            action(Statistic_N)
            {
                ApplicationArea = All;
                Caption = '&WS Statistic';
                Tooltip = '&WS Statistic';
                Image = Statistics;

                trigger OnAction()
                var
                    BETFNScnpWhseShptStats: Page "BET FN Scnp Whse Shpt Stats";
                begin
                    BETFNScnpWhseShptStats.Run();
                end;
            }
            action(PostWhse_N)
            {
                ApplicationArea = All;
                Caption = 'Post WS';
                Tooltip = 'Post WS';
                Image = PostedOrder;

                trigger OnAction()
                var
                    BETFNScanpageWhseShptPost: Page "BET FN Scanpage Whse Shpt Post";
                begin
                    BETFNScanpageWhseShptPost.Run();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Package', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(ControlScan_N_Promoted; ControlScan_N)
                {
                }
                actionref(CreatePackage_N_Promoted; CreatePackage_N)
                {
                }
                actionref(RetoureScan_N_Promoted; RetoureScan_N)
                {
                }
                actionref(PackageWeighing_N_Promoted; PackageWeighing_N)
                {
                }
                actionref(PackageTracking_N_Promoted; PackageTracking_N)
                {
                }
                actionref("Repack &Container to Package_Promoted"; "Repack &Container to Package")
                {
                }
                actionref("Repack &One Item Orders_Promoted"; "Repack &One Item Orders")
                {
                }
                actionref(PStatistic_N_Promoted; PStatistic_N)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Warehouse Shipment', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref(Statistic_N_Promoted; Statistic_N)
                {
                }
                actionref(PostWhse_N_Promoted; PostWhse_N)
                {
                }
            }
        }
    }
}

