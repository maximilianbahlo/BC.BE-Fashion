/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5407854 "BET FN PickgPrpsl Bat SetupCrd"
{
    // beterna MTH 01.10.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Picking Proposal Batch Setup';
    SourceTable = "BET FN Picking Prpsl Bat Setup";

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Processing Type"; Rec."Processing Type")
                {
                    ToolTip = 'Specifies the Processing Type.';
                }
                field("Create Whse.Ship for till %"; Rec."Create Whse.Ship for till %")
                {
                    ToolTip = 'Specifies if create Whse.Ship for till %.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the Active.';
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Order Priority Filter"; Rec."Order Priority Filter")
                {
                    ToolTip = 'Specifies the Order Priority Filter.';
                }
                field("Order Type (variable) Filter"; Rec."Order Type (variable) Filter")
                {
                    ToolTip = 'Specifies the Order Type (variable) Filter.';
                }
                field("Shipment Date Formula"; Rec."Shipment Date Formula")
                {
                    ToolTip = 'Specifies the Shipment Date Formula.';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ToolTip = 'Specifies the Location Filter.';
                }
                field("Sell-to Customer Filter"; Rec."Sell-to Customer Filter")
                {
                    ToolTip = 'Specifies the Sell-to Customer Filter.';
                }
                field("Customer Group Filter"; Rec."Customer Group Filter")
                {
                    ToolTip = 'Specifies the Customer Group Filter.';
                }
                field("Salesperson Code Filter"; Rec."Salesperson Code Filter")
                {
                    ToolTip = 'Specifies the Salesperson Code Filter.';
                }
                field("Shipping Agent Code Filter"; Rec."Shipping Agent Code Filter")
                {
                    ToolTip = 'Specifies the Shipping Agent Code Filter.';
                }
                field("Shipment Method Filter"; Rec."Shipment Method Filter")
                {
                    ToolTip = 'Specifies the Shipment Method Filter.';
                }
                field("Currency Code Filter"; Rec."Currency Code Filter")
                {
                    ToolTip = 'Specifies the Currency Code Filter.';
                }
                field("Ship-to Country Code Filter"; Rec."Ship-to Country Code Filter")
                {
                    ToolTip = 'Specifies the Ship-to Country Code Filter.';
                }
            }
            group(Date)
            {
                Caption = 'Execution Date';
                field(Interval; Rec.Interval)
                {
                    ToolTip = 'Specifies the Interval.';

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    ToolTip = 'Specifies the Monthly Interval.';
                    Editable = MonthlyEdit_G;

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Special Day"; Rec."Special Day")
                {
                    ToolTip = 'Specifies the Special Day.';
                    Editable = SpecialDayEdit_G;
                }
                field(NextDocumentDate; Rec.NextDocumentDate)
                {
                    ToolTip = 'Specifies the NextDocumentDate.';
                }
                group(Control5079212)
                {
                    ShowCaption = false;
                    field(Monday; Rec.Monday)
                    {
                        ToolTip = 'Specifies the Monday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Tuesday; Rec.Tuesday)
                    {
                        ToolTip = 'Specifies the Tuesday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Wednesday; Rec.Wednesday)
                    {
                        ToolTip = 'Specifies the Wednesday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Thursday; Rec.Thursday)
                    {
                        ToolTip = 'Specifies the Thursday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Friday; Rec.Friday)
                    {
                        ToolTip = 'Specifies the Friday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Saturday; Rec.Saturday)
                    {
                        ToolTip = 'Specifies the Saturday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Sunday; Rec.Sunday)
                    {
                        ToolTip = 'Specifies the Sunday.';
                        Editable = WeeklyEdit_G;
                    }
                }
            }
            group(History)
            {
                Caption = 'History';
                field("Last Executing"; Rec."Last Executing")
                {
                    ToolTip = 'Specifies the Last Executing.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Start Batch")
            {
                Caption = 'Start Batch';
                ToolTip = 'Start Batch';
                Image = Start;

                trigger OnAction()
                var
                    NASPickingProposalMgt_LC: Codeunit "BET FN NAS Picking Prpsl Mgt";
                begin
                    NASPickingProposalMgt_LC.CreateProcessPickingProposal(Rec, false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Start Batch_Promoted"; "Start Batch")
                {
                }
            }
        }
    }

    var
        MonthlyEdit_G: Boolean;
        SpecialDayEdit_G: Boolean;
        WeeklyEdit_G: Boolean;

    procedure SetEdit(PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup"; FromOpen_P: Boolean)
    begin
        if not FromOpen_P then CurrPage.SaveRecord(); //sonst bei Öffnen wieder auf Initial
        WeeklyEdit_G := false;
        MonthlyEdit_G := false;
        SpecialDayEdit_G := false;
        case PickingProposalBatchSetup_PT.Interval of
            Rec.Interval::Weekly:
                WeeklyEdit_G := true;
            Rec.Interval::Monthly:
                begin
                    MonthlyEdit_G := true;
                    case Rec."Monthly Interval" of
                        Rec."Monthly Interval"::"Special Day":
                            SpecialDayEdit_G := true;
                    end;
                end;
        end;
        CurrPage.Update(false);
    end;
}

