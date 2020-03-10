page 5407854 "Pick. Prop. Batch Setup Card"
{
    // beterna MTH 01.10.2018 Objekt angelegt

    Caption = 'Picking Proposal Batch Setup';
    SourceTable = "Picking Proposal Batch Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Processing Type"; "Processing Type")
                {
                }
                field("Create Whse.Ship for till %"; "Create Whse.Ship for till %")
                {
                }
                field(Sequence; Sequence)
                {
                }
                field(Active; Active)
                {
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Order Priority Filter"; "Order Priority Filter")
                {
                }
                field("Order Type (variable) Filter"; "Order Type (variable) Filter")
                {
                }
                field("Shipment Date Formula"; "Shipment Date Formula")
                {
                }
                field("Location Filter"; "Location Filter")
                {
                }
                field("Sell-to Customer Filter"; "Sell-to Customer Filter")
                {
                }
                field("Customer Group Filter"; "Customer Group Filter")
                {
                }
                field("Salesperson Code Filter"; "Salesperson Code Filter")
                {
                }
                field("Shipping Agent Code Filter"; "Shipping Agent Code Filter")
                {
                }
                field("Shipment Method Filter"; "Shipment Method Filter")
                {
                }
                field("Currency Code Filter"; "Currency Code Filter")
                {
                }
                field("Ship-to Country Code Filter"; "Ship-to Country Code Filter")
                {
                }
            }
            group(Date)
            {
                Caption = 'Execution Date';
                field(Interval; Interval)
                {

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Monthly Interval"; "Monthly Interval")
                {
                    Editable = MonthlyEdit_G;

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Special Day"; "Special Day")
                {
                    Editable = SpecialDayEdit_G;
                }
                field(NextDocumentDate; NextDocumentDate)
                {
                }
                group(Control5079212)
                {
                    ShowCaption = false;
                    field(Monday; Monday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Tuesday; Tuesday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Wednesday; Wednesday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Thursday; Thursday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Friday; Friday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Saturday; Saturday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Sunday; Sunday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                }
            }
            group(History)
            {
                Caption = 'History';
                field("Last Executing"; "Last Executing")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            action("Start Batch")
            {
                Caption = 'Start Batch';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    NASPickingProposalMgt_LC: Codeunit "NAS Picking Proposal Mgt.";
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
    procedure SetEdit(PickingProposalBatchSetup_PT: Record "Picking Proposal Batch Setup"; FromOpen_P: Boolean)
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

