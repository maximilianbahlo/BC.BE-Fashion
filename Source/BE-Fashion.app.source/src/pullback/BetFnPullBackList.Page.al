/// <summary>
/// [pullback]
/// </summary>
page 5594101 "BET FN Pull Back List"
{
    Caption = 'Pull Back Documents';
    CardPageId = "BET FN Pull Back";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Pull Back Header";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ToolTip = 'Specifies the No..';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(PullBackToLocation; Rec."Pull Back to Location")
                {
                    ToolTip = 'Specifies the Pull Back to Location.';
                }
                field(PullBackToAllBlockLoc; Rec."Pull Back to all. Block. Loc.")
                {
                    ToolTip = 'Specifies the Pull Back to all. Block. Loc..';
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                    ToolTip = 'Specifies the Item Colour Filtertext.';
                }
                field(LocationFiltertext; Rec."Location Filtertext")
                {
                    ToolTip = 'Specifies the Location Filtertext.';
                }
                field(NoOfFromLocations; Rec."No. of From Locations")
                {
                    ToolTip = 'Specifies the No. of From Locations.';
                }
                field(NoOfItemColours; Rec."No. of Item Colours")
                {
                    ToolTip = 'Specifies the No. of Item Colours.';
                }
                field(LocationgroupFilter; Rec."Locationgroup Filter")
                {
                    ToolTip = 'Specifies the Locationgroup Filter.';
                }
                field(ScanAllowOnlyThisItems; Rec."Scan allow only this Items")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan allow only this Items.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
                {
                    ToolTip = 'Specifies the No. of Loc. Scan not started.';
                }
                field(NoOfLocScanStartNotFin; Rec."No. of Loc. Scan startNot fin")
                {
                    ToolTip = 'Specifies the No. of Loc. Scan started and not finished.';
                }
                field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
                {
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field(PullBackMgt_GCCalcFinishedPercentRec; PullBackMgt_GC.CalcFinishedPercent(Rec))
                {
                    Caption = 'No. of Loc. Scan finished';
                    ExtendedDatatype = Ratio;
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field(AllSizes; Rec."All Sizes")
                {
                    Visible = false;
                    ObsoleteReason = '#26273 Pending removal - field will be removed in future updates. Use Ignore on SKU per Loc instead.';
                    ObsoleteTag = '22.1';
                    ObsoleteState = Pending;
                    ToolTip = 'Specifies the All Sizes send back.';
                }
                field(Startdate; Rec.Startdate)
                {
                    ToolTip = 'Specifies the Start date.';
                }
                field(Enddate; Rec.Enddate)
                {
                    ToolTip = 'Specifies the End date.';
                }
                field(ReturnReasonCode; Rec."Return Reason Code")
                {
                    ToolTip = 'Specifies the Return Reason Code.';
                }
                field(ReturnReasonDescription; Rec."Return Reason Description")
                {
                    ToolTip = 'Specifies the Return Reason Description.';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Created by user.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedDate; Rec."Created Date")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Created Date.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Created Time.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    var
        PullBackMgt_GC: Codeunit "BET FN Pull Back Mgt.";
}

