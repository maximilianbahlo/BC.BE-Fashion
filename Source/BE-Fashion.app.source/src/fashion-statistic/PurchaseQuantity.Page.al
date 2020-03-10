page 5079417 "Purchase Quantity"
{
    Caption = 'Purchase Quantity';
    PageType = List;
    SaveValues = true;
    SourceTable = "Fashion Statistic";
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            field(SeasonFT; SeasonFT)
            {
            }
            field(ItemCatFT; ItemCatFT)
            {
                Caption = 'Item Category Filter';
            }
            field(VendorFT; VendorFT)
            {
                Caption = 'Vendor Filter';
            }
            part(LiquUebersZeilen; "Purchase Quantity Lines")
            {
            }
            field("Period Type"; PeriodType_G)
            {
                OptionCaption = 'Day,Week,Month,Quarter,Year,AccountingPeriod';
                ToolTip = 'Day';

                trigger OnValidate()
                begin
                    if PeriodType_G = PeriodType_G::AccountingPeriod then
                        AccountingPerioPeriodTypeGOnVa();
                    if PeriodType_G = PeriodType_G::Year then
                        YearPeriodTypeGOnValidate();
                    if PeriodType_G = PeriodType_G::Quarter then
                        QuarterPeriodTypeGOnValidate();
                    if PeriodType_G = PeriodType_G::Month then
                        MonthPeriodTypeGOnValidate();
                    if PeriodType_G = PeriodType_G::Week then
                        WeekPeriodTypeGOnValidate();
                    if PeriodType_G = PeriodType_G::Day then
                        DayPeriodTypeGOnValidate();
                end;
            }
            field("Amount Type"; AmountType_G)
            {
                OptionCaption = 'Net Change,Balance to Date';
                ToolTip = 'Net Change';

                trigger OnValidate()
                begin
                    if AmountType_G = AmountType_G::"Saldo bis Datum" then
                        SaldobisDatumAmountTypeGOnVali();
                    if AmountType_G = AmountType_G::"Net Change" then
                        NetChangeAmountTypeGOnValidate();
                end;
            }
            field(LocFT; LocFT)
            {
            }
            field(PurchFT; PurchFT)
            {
            }
            label(Control18)
            {
                Caption = 'Outst. Order Quantities';
                Style = Strong;
                StyleExpr = TRUE;
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        UnterFormAufdat();
    end;

    var
        PeriodType_G: Option Day,Week,Month,Quarter,Year,AccountingPeriod;
        AmountType_G: Option "Net Change","Saldo bis Datum";

    [Scope('OnPrem')]
    procedure UnterFormAufdat()
    begin
        CurrPage.LiquUebersZeilen.Page.Def(Rec, PeriodType_G, AmountType_G);
    end;

    local procedure DayPeriodTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure WeekPeriodTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure MonthPeriodTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure QuarterPeriodTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure YearPeriodTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure AccountingPerioPeriodTypOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure NetChangeAmountTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure SaldobisDatumAmountTypeGOnPush()
    begin
        UnterFormAufdat();
    end;

    local procedure DayPeriodTypeGOnValidate()
    begin
        DayPeriodTypeGOnPush();
    end;

    local procedure WeekPeriodTypeGOnValidate()
    begin
        WeekPeriodTypeGOnPush();
    end;

    local procedure MonthPeriodTypeGOnValidate()
    begin
        MonthPeriodTypeGOnPush();
    end;

    local procedure QuarterPeriodTypeGOnValidate()
    begin
        QuarterPeriodTypeGOnPush();
    end;

    local procedure YearPeriodTypeGOnValidate()
    begin
        YearPeriodTypeGOnPush();
    end;

    local procedure AccountingPerioPeriodTypeGOnVa()
    begin
        AccountingPerioPeriodTypOnPush();
    end;

    local procedure NetChangeAmountTypeGOnValidate()
    begin
        NetChangeAmountTypeGOnPush();
    end;

    local procedure SaldobisDatumAmountTypeGOnVali()
    begin
        SaldobisDatumAmountTypeGOnPush();
    end;
}

