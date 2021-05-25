/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407507 "BET FN Scanpage"
{
    // beterna MTH 07.03.17 Anp. Caption

    ApplicationArea = All;
    Caption = 'Scanpage';
    Editable = false;
    PageType = Worksheet;
    PromotedActionCategories = 'New,Process,Report,Package,Warehouse Shipment';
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
                        StyleExpr = TRUE;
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
                        StyleExpr = TRUE;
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
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanformControlScanning_GP);
                    ScanformControlScanning_GP.Run();
                end;
            }
            action(CreatePackage_N)
            {
                ApplicationArea = All;
                Caption = '&Create Package';
                Tooltip = '&Create Package';
                Image = NewItem;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanformCreatePackage_GP);
                    ScanformCreatePackage_GP.Run();
                end;
            }
            action(RetoureScan_N)
            {
                ApplicationArea = All;
                Caption = '&Retoure Scanning';
                Tooltip = '&Retoure Scanning';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanformRetoureScanning_GP);
                    ScanformRetoureScanning_GP.Run();
                end;
            }
            action(PackageWeighing_N)
            {
                ApplicationArea = All;
                Caption = '&Weighing Package';
                Tooltip = '&Weighing Package';
                Image = Balance;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanformPackageWeighing_GP);
                    ScanformPackageWeighing_GP.Run();
                end;
            }
            action(PackageTracking_N)
            {
                ApplicationArea = All;
                Caption = 'Scan &Tracking';
                Tooltip = 'Scan &Tracking';
                Image = Track;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanpagePackageTracking_GP);
                    ScanpagePackageTracking_GP.Run();
                end;
            }
            #region [pmde]
            action("Repack &Container to Package")
            {
                Caption = 'Repack &Container to Package';
                ToolTip = 'Repack &Container to Package.';
                Image = PickLines;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Clear(ScanPageRepackMultiOrder_GP);
                    ScanPageRepackMultiOrder_GP.Run();
                end;
            }
            action("Repack &One Item Orders")
            {
                Caption = 'Repack &One Item Orders';
                ToolTip = 'Repack &One Item Orders.';
                Image = PickWorksheet;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    //CLEAR(ScanPageRepackOneItemOrder_GP);
                    //ScanPageRepackOneItemOrder_GP.RUN;
                end;
            }
            #endregion [pmde]
            action(PStatistic_N)
            {
                ApplicationArea = All;
                Caption = '&Pack. Statistic';
                Tooltip = '&Pack. Statistic';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanformPackStatistic_GP);
                    ScanformPackStatistic_GP.Run();
                end;
            }
            action(Statistic_N)
            {
                ApplicationArea = All;
                Caption = '&WS Statistic';
                Tooltip = '&WS Statistic';
                Image = Statistics;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanformStatistic_GP);
                    ScanformStatistic_GP.Run();
                end;
            }
            action(PostWhse_N)
            {
                ApplicationArea = All;
                Caption = 'Post WS';
                Tooltip = 'Post WS';
                Image = PostedOrder;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(ScanPagePostWhse_GP);
                    ScanPagePostWhse_GP.Run();
                end;
            }
        }
    }

    var
        ScanformCreatePackage_GP: Page "BET FN Scanpage Create Package";
        ScanformControlScanning_GP: Page "BET FN Scanpage Control Scng";
        ScanformRetoureScanning_GP: Page "BET FN Scanpage Return Scng";
        ScanformPackageWeighing_GP: Page "BET FN Scanpage Package Weight";
        ScanformStatistic_GP: Page "BET FN Scnp Whse Shpt Stats";
        ScanformPackStatistic_GP: Page "BET FN Scanpage Package Stats";
        ScanpagePackageTracking_GP: Page "BET FN Scanpage Package Trkg";
        ScanPagePostWhse_GP: Page "BET FN Scanpage Whse Shpt Post";
        ScanPageRepackMultiOrder_GP: Page "BET FN Scnp Repack Multi Order";
}

