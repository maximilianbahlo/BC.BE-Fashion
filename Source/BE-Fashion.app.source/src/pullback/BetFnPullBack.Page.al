/// <summary>
/// [pullback]
/// </summary>
page 5594100 "BET FN Pull Back"
{
    Caption = 'Pull Back Document';
    PageType = Card;
    SourceTable = "BET FN Pull Back Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document Type.';
                }
                field(PullBackToLocation; Rec."Pull Back to Location")
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pull Back to Location.';
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Location";
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(PullBackToLocationName; Rec."Pull Back to Location Name")
                {
                    Importance = Promoted;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pull Back to Location Name.';
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Location";
                }
                field(PullBackToVendorNo; Rec."Pullback to Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor No.';
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Vendor";
                }
                field(PullBackToVendorName; Rec."Pullback to Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor Name.';
                    Enabled = Rec."Document Type" = Rec."Document Type"::"Pull back-to Vendor";
                }
                field(ReturnReasonCode; Rec."Return Reason Code")
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Return Reason Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ReturnReasonDescription; Rec."Return Reason Description")
                {
                    Editable = false;
                    Importance = Promoted;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Return Reason Description.';
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field(Startdate; Rec.Startdate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Start date.';
                    ShowMandatory = true;
                }
                field(Enddate; Rec.Enddate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the End date.';
                    ShowMandatory = true;
                }
                field(AllSizes; Rec."All Sizes")
                {
                    Visible = false;
                    ObsoleteReason = '#26273 Pending removal - field will be removed in future updates. Use Ignore on SKU per Loc instead.';
                    ObsoleteTag = '22.1';
                    ObsoleteState = Pending;

                    Importance = Additional;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the All Sizes send back.';
                }
                field(ScanAllowOnlyThisItems; Rec."Scan allow only this Items")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan allow only this Items.';
                }
                field("Allow partly posting"; Rec."Allow partly posting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the scan is allowed to post the document multiple times.';
                    Editable = not (Rec.Status = Rec.Status::Scan) or not (Rec.Status = Rec.Status::Finished);
                }
                field(NoOfFromLocations; Rec."No. of From Locations")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of From Locations.';
                }
                field(NoOfItemColours; Rec."No. of Item Colours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Item Colours.';
                }
                field(TotalInventory; Rec."Total Inventory")
                {
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Inventory.';
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    Importance = Promoted;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                }
            }
            group(Information)
            {
                field(CreatedDate; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Date.';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Time.';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    Importance = Promoted;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by user.';
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Colour Filtertext.';
                }
                field(LocationFiltertext; Rec."Location Filtertext")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Filtertext.';
                }
                field(LocationgroupFilter; Rec."Locationgroup Filter")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Locationgroup Filter.';
                }
                field(UpdateSKUPerLocationDate; Rec."Update SKU per Location Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Update SKU per Location Date.';
                }
                field(UpdateSKUPerLocationTime; Rec."Update SKU per Location Time")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Update SKU per Location Time.';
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
                    ApplicationArea = All;
                }
                part("From Locations"; "BET FN Pull Back Locations")
                {
                    Caption = 'From Locations';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.", "From Location Code");
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                }
            }
            part("Scan Request"; "BET FN Pull Back Scan Request")
            {
                Caption = 'Scan Request';
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "From Location Code");
                ApplicationArea = All;
                Editable = false;
            }
        }
        area(factboxes)
        {
            systempart(Control71527; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control71528; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ApplicationArea = All;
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
        area(processing)
        {
            action("Get Item Colours")
            {
                Caption = 'Get Item Colours';
                Image = Item;
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
                ToolTip = 'Reset Status.';

                trigger OnAction()
                var
                    PullBackHeaderMgt_LC: Codeunit "BET FN Pull Back Mgt.";
                begin
                    Clear(PullBackHeaderMgt_LC);
                    PullBackHeaderMgt_LC.ResetStatus(Rec);
                end;
            }
            action(Action71536)
            {
                Caption = 'Statistic';
                Image = Statistics;
                RunObject = Page "BET FN Pull Back Statistic";
                RunPageLink = "No." = field("No.");
                RunPageView = sorting("No.");
                ApplicationArea = All;
                ToolTip = 'Statistic.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22622 Pending removal - action will be replaced by new action Statistics';
                ObsoleteTag = '21.3';
            }
            action(Statistics)
            {
                Caption = 'Statistic';
                Image = Statistics;
                RunObject = Page "BET FN Pull Back Statistic";
                RunPageLink = "No." = field("No.");
                RunPageView = sorting("No.");
                ApplicationArea = All;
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

#pragma warning disable AL0432
                actionref(Action71536_Promoted; Action71536)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22622 Pending removal - action will be replaced by new action Statistics';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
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

