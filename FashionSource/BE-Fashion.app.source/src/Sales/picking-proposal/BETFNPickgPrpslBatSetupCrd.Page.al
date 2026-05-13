/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5407854 "BET FN PickgPrpsl Bat SetupCrd"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Picking Proposal Batch Setup';
    SourceTable = "BET FN Picking Prpsl Bat Setup";
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Processing Type"; Rec."Processing Type")
                {
                }
                field("Create Whse.Ship for till %"; Rec."Create Whse.Ship for till %")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48866 Pending removal - confusing field name, will be moved to "Create Whse.Ship start at %", will be removed in version 30.0.';
                    ObsoleteTag = '28.0';
                    Visible = false;
                }
                field("Create Whse.Ship start at %"; Rec."Create Whse.Ship start at %")
                {
                }
                field("Threshold Value"; Rec."Threshold Value")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        SetUseThresholdValueEditable();
                        CurrPage.Update(false);
                    end;
                }
                field("Use Threshold Value"; Rec."Use Threshold Value")
                {
                    Editable = UseThresholdValueEditable_G;
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field(Active; Rec.Active)
                {
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Order Priority Filter"; Rec."Order Priority Filter")
                {
                }
                field("Order Type (variable) Filter"; Rec."Order Type (variable) Filter")
                {
                }
                field("Shipment Date Formula"; Rec."Shipment Date Formula")
                {
                }
                field("Location Filter"; Rec."Location Filter")
                {
                }
                field("Sell-to Customer Filter"; Rec."Sell-to Customer Filter")
                {
                }
                field("Customer Group Filter"; Rec."Customer Group Filter")
                {
                }
                field("Salesperson Code Filter"; Rec."Salesperson Code Filter")
                {
                }
                field("Shipping Agent Code Filter"; Rec."Shipping Agent Code Filter")
                {
                }
                field("Shipment Method Filter"; Rec."Shipment Method Filter")
                {
                }
                field("Currency Code Filter"; Rec."Currency Code Filter")
                {
                }
                field("Ship-to Country Code Filter"; Rec."Ship-to Country Code Filter")
                {
                }
            }
            group(Date)
            {
                Caption = 'Execution Date';
                field(Interval; Rec.Interval)
                {
                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    Editable = MonthlyEdit_G;

                    trigger OnValidate()
                    begin
                        SetEdit(Rec, false);
                    end;
                }
                field("Special Day"; Rec."Special Day")
                {
                    Editable = SpecialDayEdit_G;
                }
                field(NextDocumentDate; Rec.NextDocumentDate)
                {
                }
                group(Control5079212)
                {
                    ShowCaption = false;
                    field(Monday; Rec.Monday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Tuesday; Rec.Tuesday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Wednesday; Rec.Wednesday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Thursday; Rec.Thursday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Friday; Rec.Friday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Saturday; Rec.Saturday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                    field(Sunday; Rec.Sunday)
                    {
                        Editable = WeeklyEdit_G;
                    }
                }
            }
            group(History)
            {
                Caption = 'History';
                field("Last Executing"; Rec."Last Executing")
                {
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

    trigger OnAfterGetCurrRecord()
    begin
        SetUseThresholdValueEditable();
    end;

    var
        MonthlyEdit_G: Boolean;
        SpecialDayEdit_G: Boolean;
        UseThresholdValueEditable_G: Boolean;
        WeeklyEdit_G: Boolean;

    procedure SetEdit(PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup"; FromOpen_P: Boolean)
    begin
        if not FromOpen_P then CurrPage.SaveRecord(); //sonst bei Öffnen wieder auf Initial
        WeeklyEdit_G := false;
        MonthlyEdit_G := false;
        SpecialDayEdit_G := false;
        SetUseThresholdValueEditable();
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

    local procedure SetUseThresholdValueEditable()
    begin
        UseThresholdValueEditable_G := Rec."Threshold Value" <> 0;
    end;
}

