/// <summary>
/// [scenario]
/// Modules: 
/// </summary>
page 5138654 "BET FN Scenario"
{
    ApplicationArea = All;
    Caption = 'Scenario';
    PageType = Card;
    SourceTable = "BET FN Scenario";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("Opening Stock"; Rec."Opening Stock")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Opening Stock.';
                    DecimalPlaces = 0 : 0;
                }
                field("Real. Sal. Am. per Year"; Rec."Real. Sal. Am. per Year")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Sal. Am. per Year.';
                    DecimalPlaces = 0 : 0;
                }
                field(Deduction; Rec.Deduction)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deduction.';
                    DecimalPlaces = 0 : 0;
                }
                field(Discount; Rec.Discount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount.';
                    DecimalPlaces = 0 : 0;
                }
                field("Purchase Value Gross"; Rec."Purchase Value Gross")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Value Gross.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Closing Stock"; Rec."Closing Stock")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Closing Stock.';
                    DecimalPlaces = 0 : 0;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                    Editable = false;
                }
                field("Closing Stock Rate"; Rec."Closing Stock Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Closing Stock Rate.';
                }
                field("Calculation (act.)"; Rec."Calculation (act.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation (act.).';
                    Caption = 'Kalkulation (WE)';
                }
                field(Fluctuation; Rec.Fluctuation)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fluctuation.';
                }
                field("Purch. Val. in Purch. Order %"; Rec."Purch. Val. in Purch. Order %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Val. in Purch. Order %.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                part(Subform1; "BET FN Scenario Dimension")
                {
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Create Statistic Entries';
                    Tooltip = 'Create Statistic Entries';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        CreateStatisticEntries();
                    end;
                }
                action(CreatePurchStatistic)
                {
                    ApplicationArea = All;
                    Caption = 'Create Purchase Entries';
                    Tooltip = 'Create Purchase Entries';
                    Image = Purchase;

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
                    ApplicationArea = All;
                    Caption = 'Copy scenario';
                    Tooltip = 'Copy scenario';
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
        ScenarioMgmt_LC: Codeunit "BET FN Scenario Mgt";
    begin
        ScenarioMgmt_LC.CreateFashionStatisticEntries(Rec.Code);
    end;

    [Scope('OnPrem')]
    procedure CreateOrderEntries()
    var
        ScenarioMgmt_LC: Codeunit "BET FN Scenario Mgt";
    begin
        ScenarioMgmt_LC.CreatePurchaseStatisticEntries(Rec.Code);
    end;

    [Scope('OnPrem')]
    procedure CopyScenario()
    var
        ScenarioMgmt_LC: Codeunit "BET FN Scenario Mgt";
    begin
        ScenarioMgmt_LC.CopyScenario(Rec.Code);
    end;

    local procedure Subform1OnActivate()
    begin
        CurrPage.Subform1.Page.UpdateSubform1();
    end;
}

