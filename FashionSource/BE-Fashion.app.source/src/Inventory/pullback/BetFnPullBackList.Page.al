/// <summary>
/// [pullback]
/// </summary>
page 5594101 "BET FN Pull Back List"
{
    AccessByPermission = tabledata "BET FN Pull Back Header" = r;
    Caption = 'Pull Back Documents';
    CardPageId = "BET FN Pull Back";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Pull Back Header";
    UsageCategory = Lists;
    ApplicationArea = All;
    Extensible = true;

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
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                }
                field(PullBackToLocation; Rec."Pull Back to Location")
                {
                }
                field(PullBackToAllBlockLoc; Rec."Pull Back to all. Block. Loc.")
                {
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                }
                field(LocationFiltertext; Rec."Location Filtertext")
                {
                }
                field(NoOfFromLocations; Rec."No. of From Locations")
                {
                }
                field(NoOfItemColours; Rec."No. of Item Colours")
                {
                }
                field(LocationgroupFilter; Rec."Locationgroup Filter")
                {
                }
                field(ScanAllowOnlyThisItems; Rec."Scan allow only this Items")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                }
                field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
                {
                }
                field(NoOfLocScanStartNotFin; Rec."No. of Loc. Scan startNot fin")
                {
                }
                field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
                {
                }
                field(PullBackMgt_GCCalcFinishedPercentRec; PullBackMgt_GC.CalcFinishedPercent(Rec))
                {
                    Caption = 'No. of Loc. Scan finished';
                    ExtendedDatatype = Ratio;
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field(Startdate; Rec.Startdate)
                {
                }
                field(Enddate; Rec.Enddate)
                {
                }
                field(ReturnReasonCode; Rec."Return Reason Code")
                {
                }
                field(ReturnReasonDescription; Rec."Return Reason Description")
                {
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

