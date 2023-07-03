/// <summary>
/// [pullback]
/// </summary>
page 5594101 "BET FN Pull Back List"
{
    Caption = 'Pull Back Documents';
    CardPageID = "BET FN Pull Back";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Pull Back Header";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No..';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document Type.';
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(PullBackToLocation; Rec."Pull Back to Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pull Back to Location.';
                }
                field(PullBackToAllBlockLoc; Rec."Pull Back to all. Block. Loc.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pull Back to all. Block. Loc..';
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Colour Filtertext.';
                }
                field(LocationFiltertext; Rec."Location Filtertext")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Filtertext.';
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
                field(LocationgroupFilter; Rec."Locationgroup Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Locationgroup Filter.';
                }
                field(ScanAllowOnlyThisItems; Rec."Scan allow only this Items")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan allow only this Items.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                }
                field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Loc. Scan not started.';
                }
                field(NoOfLocScanStartNotFin; Rec."No. of Loc. Scan startNot fin")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Loc. Scan started and not finished.';
                }
                field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field(PullBackMgt_GCCalcFinishedPercentRec; PullBackMgt_GC.CalcFinishedPercent(Rec))
                {
                    Caption = 'No. of Loc. Scan finished';
                    ExtendedDatatype = Ratio;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field(AllSizes; Rec."All Sizes")
                {
                    Visible = false;
                    ObsoleteReason = '#26273 Pending removal - field will be removed in future updates. Use Ignore on SKU per Loc instead.';
                    ObsoleteTag = '22.1';
                    ObsoleteState = Pending;

                    ApplicationArea = All;
                    ToolTip = 'Specifies the All Sizes send back.';
                }
                field(Startdate; Rec.Startdate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Start date.';
                }
                field(Enddate; Rec.Enddate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the End date.';
                }
                field(ReturnReasonCode; Rec."Return Reason Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Return Reason Code.';
                }
                field(ReturnReasonDescription; Rec."Return Reason Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Return Reason Description.';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by user.';
                }
                field(CreatedDate; Rec."Created Date")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Date.';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Time.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    var
        PullBackMgt_GC: Codeunit "BET FN Pull Back Mgt.";
}

