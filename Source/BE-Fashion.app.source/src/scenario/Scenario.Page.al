page 5138654 Scenario
{
    Caption = 'Scenario';
    PageType = Card;
    SourceTable = Scenario;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Opening Stock"; "Opening Stock")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Real. Sal. Am. per Year"; "Real. Sal. Am. per Year")
                {
                    DecimalPlaces = 0 : 0;
                }
                field(Deduction; Deduction)
                {
                    DecimalPlaces = 0 : 0;
                }
                field(Discount; Discount)
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Purchase Value Gross"; "Purchase Value Gross")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Closing Stock"; "Closing Stock")
                {
                    DecimalPlaces = 0 : 0;
                }
                field(Active; Active)
                {
                    Editable = false;
                }
                field("Closing Stock Rate"; "Closing Stock Rate")
                {
                }
                field("Calculation (act.)"; "Calculation (act.)")
                {
                    Caption = 'Kalkulation (WE)';
                }
                field(Fluctuation; Fluctuation)
                {
                }
                field("Purch. Val. in Purch. Order %"; "Purch. Val. in Purch. Order %")
                {
                }
                field("VAT %"; "VAT %")
                {
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                part(Subform1; "Scenario Dimension")
                {
                    SubPageLink = "Scenario Code" = FIELD(Code);
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action(CreateStatistic)
                {
                    Caption = 'Create Statistic Entries';

                    trigger OnAction()
                    begin
                        CreateStatisticEntries();
                    end;
                }
                action(CreatePurchStatistic)
                {
                    Caption = 'Create Purchase Entries';

                    trigger OnAction()
                    begin
                        CreateOrderEntries();
                    end;
                }
                separator(Action1117300015)
                {
                }
                action(CopyScenarioAction)
                {
                    Caption = 'Copy scenario';
                    Image = CopyDocument;

                    trigger OnAction()
                    begin
                        CopyScenario();
                    end;
                }
            }
        }
    }

    [Scope('OnPrem')]
    procedure CreateStatisticEntries()
    var
        ScenarioMgmt_LC: Codeunit "Scenario Mgt.";
    begin
        ScenarioMgmt_LC.CreateFashionStatisticEntries(Code);
    end;

    [Scope('OnPrem')]
    procedure CreateOrderEntries()
    var
        ScenarioMgmt_LC: Codeunit "Scenario Mgt.";
    begin
        ScenarioMgmt_LC.CreatePurchaseStatisticEntries(Code);
    end;

    [Scope('OnPrem')]
    procedure CopyScenario()
    var
        ScenarioMgmt_LC: Codeunit "Scenario Mgt.";
    begin
        ScenarioMgmt_LC.CopyScenario(Code);
    end;

    local procedure Subform1OnActivate()
    begin
        CurrPage.Subform1.Page.UpdateSubform1();
    end;
}

