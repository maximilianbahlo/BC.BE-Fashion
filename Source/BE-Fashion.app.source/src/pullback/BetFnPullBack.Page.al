/// <summary>
/// [pullback]
/// </summary>
page 5594100 "BET FN Pull Back"
{
    Caption = 'Pull Back Document';
    PageType = Card;
    SourceTable = "BET FN Pull Back Header";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field(PullBackToLocation; Rec."Pull Back to Location")
                {
                    ShowMandatory = true;
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Location";
                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field(PullBackToLocationName; Rec."Pull Back to Location Name")
                {
                    Importance = Promoted;
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Location";
                }
                field(PullBackToVendorNo; Rec."Pullback to Vendor No.")
                {
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Vendor";
                }
                field(PullBackToVendorName; Rec."Pullback to Vendor Name")
                {
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Vendor";
                }
                field(ReturnReasonCode; Rec."Return Reason Code")
                {
                    ShowMandatory = true;
                }
                field(ReturnReasonDescription; Rec."Return Reason Description")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                }
                field(Startdate; Rec.Startdate)
                {
                    ShowMandatory = true;
                }
                field(Enddate; Rec.Enddate)
                {
                    ShowMandatory = true;
                }
                field(AllSizes; Rec."All Sizes")
                {
                    Visible = false;
                    ObsoleteReason = '#26273 Pending removal - field will be removed in future updates. Use Ignore on SKU per Loc instead.';
                    ObsoleteTag = '22.1';
                    ObsoleteState = Pending;

                    Importance = Additional;
                }
                field(ScanAllowOnlyThisItems; Rec."Scan allow only this Items")
                {
                }
                field("Allow partly posting"; Rec."Allow partly posting")
                {
                    Editable = not (Rec.Status = Rec.Status::Scan) or not (Rec.Status = Rec.Status::Finished);
                }
                field(NoOfFromLocations; Rec."No. of From Locations")
                {
                }
                field(NoOfItemColours; Rec."No. of Item Colours")
                {
                }
                field(TotalInventory; Rec."Total Inventory")
                {
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    Importance = Promoted;
                }
            }
            group(Information)
            {
                field(CreatedDate; Rec."Created Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    Importance = Promoted;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                    Editable = false;
                }
                field(LocationFiltertext; Rec."Location Filtertext")
                {
                    Editable = false;
                }
                field(LocationgroupFilter; Rec."Locationgroup Filter")
                {
                    Editable = false;
                }
                field(UpdateSKUPerLocationDate; Rec."Update SKU per Location Date")
                {
                    Editable = false;
                }
                field(UpdateSKUPerLocationTime; Rec."Update SKU per Location Time")
                {
                    Editable = false;
                }
            }
            group(ItemsAndLocations)
            {
                Caption = 'Items and Locations';
                part("Item Colours"; "BET FN Pull Back Item Colour")
                {
                    Caption = 'Item Colours';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.", "Item No.", "Colour Code");
                }
                part("From Locations"; "BET FN Pull Back Locations")
                {
                    Caption = 'From Locations';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.", "From Location Code");
                }
            }
            group(SKUPerLocation)
            {
                Caption = 'SKU per Location';
                part("SKU per Location"; "BET FN Pull Back SKU per Loc.")
                {
                    Caption = 'SKU per Location';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.", "Line No.");
                }
            }
            part("Scan Request"; "BET FN Pull Back Scan Request")
            {
                Caption = 'Scan Request';
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "From Location Code");
                Editable = false;
            }
        }
        area(FactBoxes)
        {
            systempart(Control71527; Notes)
            {
            }
            systempart(Control71528; Links)
            {
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ToolTip = 'Scan Request for Location.';

                trigger OnAction()
                var
                    PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
                    PullBackPrintScanRequest_LR: Report "BET FN Pull Back Scan Request";
                begin
                    Clear(PullBackScanRequest_LT);
                    Clear(PullBackPrintScanRequest_LR);
                    PullBackScanRequest_LT.SetRange("Document No.", Rec."No.");
                    PullBackPrintScanRequest_LR.SetTableView(PullBackScanRequest_LT);
                    PullBackPrintScanRequest_LR.RunModal();
                end;
            }
        }
        area(Processing)
        {
            action("Get Item Colours")
            {
                Caption = 'Get Item Colours';
                Image = Item;
                ToolTip = 'Get Item Colours.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.GetItems(Rec);
                end;
            }
            action("Get Locations")
            {
                Caption = 'Get Locations';
                Image = MachineCenter;
                ToolTip = 'Get Locations.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.GetLocations(Rec);
                end;
            }
            action("Calculate SKU per Location")
            {
                Caption = 'Calculate SKU per Location';
                Image = Calculate;
                Visible = false;
                ToolTip = 'Calculate SKU per Location.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.CalculateSKUperLocation(Rec, false);
                end;
            }
            action("Calc SKU per Locaton Inventory")
            {
                Caption = 'Calc SKU per Locaton (from Inventory)';
                Image = CalculateBalanceAccount;
                ToolTip = 'Calc SKU per Locaton (from Inventory).';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.CalculateSKUperLocation(Rec, true);
                end;
            }
            action("Release for Scan")
            {
                Caption = 'Release for Scan';
                Image = ReleaseDoc;
                ToolTip = 'Release for Scan.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.ReleaseForScan(Rec);
                end;
            }
            action(Finish)
            {
                Caption = 'Finish';
                Image = Close;
                ToolTip = 'Finish.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.FinishDocument(Rec);
                end;
            }
            action("Reset Status")
            {
                Caption = 'Reset Status';
                Image = ReOpen;
                ToolTip = 'Reset Status.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.ResetStatus(Rec);
                end;
            }
            action(Statistics)
            {
                Caption = 'Statistic';
                Image = Statistics;
                RunObject = page "BET FN Pull Back Statistic";
                RunPageLink = "No." = field("No.");
                RunPageView = sorting("No.");
                ToolTip = 'Statistic.';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Get Item Colours_Promoted"; "Get Item Colours")
                {
                }
                actionref("Get Locations_Promoted"; "Get Locations")
                {
                }
                actionref("Calculate SKU per Location_Promoted"; "Calculate SKU per Location")
                {
                }
                actionref("Calc SKU per Locaton Inventory_Promoted"; "Calc SKU per Locaton Inventory")
                {
                }
                actionref("Release for Scan_Promoted"; "Release for Scan")
                {
                }
                actionref(Finish_Promoted; Finish)
                {
                }
                actionref("Reset Status_Promoted"; "Reset Status")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref(ScanRequestForLocation_Promoted; ScanRequestForLocation)
                {
                }
            }
        }
    }
}

