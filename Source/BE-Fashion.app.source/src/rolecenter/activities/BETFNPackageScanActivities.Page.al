/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232686 "BET FN Package Scan Activities"
{
    Caption = 'Package Scan Activities';
    PageType = CardPart;
    SourceTable = "BET FN Store Mgt Cue";

    layout
    {
        area(content)
        {
            group(PackageScan)
            {
                Caption = '';
                cuegroup(PackageCues)
                {
                    Caption = 'Packages';
                    field("Packages In Transit To Store"; Rec."Packages In Transit To Store")
                    {
                        DrillDownPageId = "BET FN Package Archive List";
                        Caption = 'In transit to Store';
                        ToolTip = 'Specifies the Packages in transit to the store.';
                        ApplicationArea = All;
                    }
                    field("Packages to be Claimed"; Rec."Packages to be Claimed")
                    {
                        DrillDownPageId = "BET FN Package Archive List";
                        Caption = 'To be Claimed';
                        ToolTip = 'Specifies the Packages ready to be claimed.';
                        ApplicationArea = All;
                    }
                }

                cuegroup(ScanActions)
                {
                    Caption = 'Actions';
                    actions
                    {
                        action("Package Receipt")
                        {
                            ApplicationArea = All;
                            Caption = 'Receive Packages';
                            Image = TileNew;
                            ToolTip = 'Open a new package scan document to receive arriving packages.';

                            trigger OnAction()
                            var
                                BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                                BETFNPackageScanType: Enum "BET FN Package Scan Type";
                            begin
                                BETFNPackageScanMgt.OpenNewScanPage(BETFNPackageScanType::Receive);
                            end;
                        }
                        action("Package Claim")
                        {
                            ApplicationArea = All;
                            Caption = 'Package Claim';
                            Image = TilePeople;
                            ToolTip = 'Open a new package scan document to process a package claim.';

                            trigger OnAction()
                            var
                                BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                                BETFNPackageScanType: Enum "BET FN Package Scan Type";
                            begin
                                BETFNPackageScanMgt.OpenNewScanPage(BETFNPackageScanType::Claim);
                            end;
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        GetFilterValues();
    end;

    procedure GetFilterValues()
    var
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        LocationFilter: Text;
    begin
        LocationFilter := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), false);
        if LocationFilter = '' then
            LocationFilter := BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(CopyStr(UserId(), 1, 50));

        Rec.SetFilter("Location Filter", LocationFilter);
    end;
}
