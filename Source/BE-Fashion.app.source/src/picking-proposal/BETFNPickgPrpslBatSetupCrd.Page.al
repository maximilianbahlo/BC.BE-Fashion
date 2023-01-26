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
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Processing Type"; Rec."Processing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Processing Type.';
                }
                field("Create Whse.Ship for till %"; Rec."Create Whse.Ship for till %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if create Whse.Ship for till %.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Order Priority Filter"; Rec."Order Priority Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Priority Filter.';
                }
                field("Order Type (variable) Filter"; Rec."Order Type (variable) Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable) Filter.';
                }
                field("Shipment Date Formula"; Rec."Shipment Date Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Formula.';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Sell-to Customer Filter"; Rec."Sell-to Customer Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Filter.';
                }
                field("Customer Group Filter"; Rec."Customer Group Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Group Filter.';
                }
                field("Salesperson Code Filter"; Rec."Salesperson Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesperson Code Filter.';
                }
                field("Shipping Agent Code Filter"; Rec."Shipping Agent Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code Filter.';
                }
                field("Shipment Method Filter"; Rec."Shipment Method Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Method Filter.';
                }
                field("Currency Code Filter"; Rec."Currency Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code Filter.';
                }
                field("Ship-to Country Code Filter"; Rec."Ship-to Country Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country Code Filter.';
                }
            }
            group(Date)
            {
                Caption = 'Execution Date';
                field(Interval; Rec.Interval)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Interval.';

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Monthly Interval.';
                    Editable = MonthlyEdit_G;

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Special Day"; Rec."Special Day")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Special Day.';
                    Editable = SpecialDayEdit_G;
                }
                field(NextDocumentDate; Rec.NextDocumentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NextDocumentDate.';
                }
                group(Control5079212)
                {
                    ShowCaption = false;
                    field(Monday; Rec.Monday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Monday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Tuesday; Rec.Tuesday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Tuesday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Wednesday; Rec.Wednesday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Wednesday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Thursday; Rec.Thursday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Thursday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Friday; Rec.Friday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Friday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Saturday; Rec.Saturday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Saturday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Sunday; Rec.Sunday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sunday.';
                        Editable = WeeklyEdit_G;
                    }
                }
            }
            group(History)
            {
                Caption = 'History';
                field("Last Executing"; Rec."Last Executing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Executing.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Start Batch")
            {
                ApplicationArea = All;
                Caption = 'Start Batch';
                Tooltip = 'Start Batch';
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
        WeeklyEdit_G: Boolean;
        MonthlyEdit_G: Boolean;
        SpecialDayEdit_G: Boolean;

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

