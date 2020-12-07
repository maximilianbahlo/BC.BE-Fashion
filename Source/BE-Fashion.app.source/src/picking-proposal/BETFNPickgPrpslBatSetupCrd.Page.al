/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5407854 "BET FN PickgPrpsl Bat SetupCrd"
{
    // beterna MTH 01.10.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Picking Proposal Batch Setup';
    SourceTable = "BET FN Picking Prpsl Bat Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Processing Type"; "Processing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Processing Type.';
                }
                field("Create Whse.Ship for till %"; "Create Whse.Ship for till %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if create Whse.Ship for till %.';
                }
                field(Sequence; Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Order Priority Filter"; "Order Priority Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Priority Filter.';
                }
                field("Order Type (variable) Filter"; "Order Type (variable) Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable) Filter.';
                }
                field("Shipment Date Formula"; "Shipment Date Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Formula.';
                }
                field("Location Filter"; "Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Sell-to Customer Filter"; "Sell-to Customer Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Filter.';
                }
                field("Customer Group Filter"; "Customer Group Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Group Filter.';
                }
                field("Salesperson Code Filter"; "Salesperson Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesperson Code Filter.';
                }
                field("Shipping Agent Code Filter"; "Shipping Agent Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code Filter.';
                }
                field("Shipment Method Filter"; "Shipment Method Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Method Filter.';
                }
                field("Currency Code Filter"; "Currency Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code Filter.';
                }
                field("Ship-to Country Code Filter"; "Ship-to Country Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country Code Filter.';
                }
            }
            group(Date)
            {
                Caption = 'Execution Date';
                field(Interval; Interval)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Interval.';

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Monthly Interval"; "Monthly Interval")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Monthly Interval.';
                    Editable = MonthlyEdit_G;

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Special Day"; "Special Day")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Special Day.';
                    Editable = SpecialDayEdit_G;
                }
                field(NextDocumentDate; NextDocumentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NextDocumentDate.';
                }
                group(Control5079212)
                {
                    ShowCaption = false;
                    field(Monday; Monday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Monday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Tuesday; Tuesday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Tuesday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Wednesday; Wednesday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Wednesday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Thursday; Thursday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Thursday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Friday; Friday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Friday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Saturday; Saturday)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Saturday.';
                        Editable = WeeklyEdit_G;
                    }
                    field(Sunday; Sunday)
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
                field("Last Executing"; "Last Executing")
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    NASPickingProposalMgt_LC: Codeunit "BET FN NAS Picking Prpsl Mgt";
                begin
                    NASPickingProposalMgt_LC.CreateProcessPickingProposal(Rec, false);
                end;
            }
        }
    }

    var
        WeeklyEdit_G: Boolean;
        MonthlyEdit_G: Boolean;
        SpecialDayEdit_G: Boolean;

    [Scope('OnPrem')]
    procedure SetEdit(PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup"; FromOpen_P: Boolean)
    begin
        if not FromOpen_P then CurrPage.SaveRecord(); //sonst bei Öffnen wieder auf Initial
        WeeklyEdit_G := false;
        MonthlyEdit_G := false;
        SpecialDayEdit_G := false;
        case PickingProposalBatchSetup_PT.Interval of
            Interval::Weekly:
                WeeklyEdit_G := true;
            Interval::Monthly:
                begin
                    MonthlyEdit_G := true;
                    case "Monthly Interval" of
                        "Monthly Interval"::"Special Day":
                            SpecialDayEdit_G := true;
                    end;
                end;
        end;
        CurrPage.Update(false);
    end;
}

