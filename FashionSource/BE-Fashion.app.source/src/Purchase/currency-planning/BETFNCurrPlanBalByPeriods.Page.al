/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407743 "BET FN Curr Plan BalbyPeriods"
{
    AccessByPermission = tabledata "BET FN Currency Plan Header" = R;
    Caption = 'Currency Balance by Periods';
    LinksAllowed = false;
    PageType = List;
    SaveValues = true;
    SourceTable = Date;
    ApplicationArea = All;
    UsageCategory = Documents;
    Extensible = true;
    Permissions = tabledata "Bank Account" = r,
        tabledata "BET FN Currency Plan Purchase" = r,
        tabledata "Purchase Line" = r;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(CurrencyCode_G2; CurrencyCode_G)
                {
                    Caption = 'Currency Code';
                    TableRelation = Currency;
                    ToolTip = 'Specifies the value of the Currency Code field.';
                    trigger OnValidate()
                    begin
                        CurrencyOnValidate();
                    end;
                }
                field(BankAccount_G2; BankAccount_G)
                {
                    Caption = 'Bank Account';
                    TableRelation = "Bank Account";
                    ToolTip = 'Specifies the value of the Bank Account field.';
                    trigger OnValidate()
                    var
                        BankAccount_LT: Record "Bank Account";
                    begin
                        if BankAccount_LT.Get(BankAccount_G) then
                            BankAccountName_G := BankAccount_LT.Name
                        else begin
                            BankAccountName_G := '';
                            BankAccount_G := '';
                        end;
                        BankAccountOnValidate();
                    end;
                }
                field(BankAccountName_G2; BankAccountName_G)
                {
                    Caption = 'Bank Account Name';
                    Editable = false;
                    TableRelation = "Bank Account";
                    ToolTip = 'Specifies the value of the Bank Account Name field.';
                }
                field(PeriodType2; PeriodType)
                {
                    Caption = 'View by';
                    ToolTip = 'Day';

                    trigger OnValidate()
                    begin
                        if PeriodType = PeriodType::"Accounting Period" then
                            PeriodPeriodTypeOnValidate();
                        if PeriodType = PeriodType::Year then
                            YearPeriodTypeOnValidate();
                        if PeriodType = PeriodType::Quarter then
                            QuarterPeriodTypeOnValidate();
                        if PeriodType = PeriodType::Month then
                            MonthPeriodTypeOnValidate();
                        if PeriodType = PeriodType::Week then
                            WeekPeriodTypeOnValidate();
                        if PeriodType = PeriodType::Day then
                            DayPeriodTypeOnValidate();
                    end;
                }
                field(PeriodStart_G2; PeriodStart_G)
                {
                    Caption = 'Period Start';
                    ToolTip = 'Specifies the value of the Period Start field.';
                    trigger OnValidate()
                    begin
                        PeriodStartOnValidate();
                    end;
                }
            }
            group(Control1)
            {
                Caption = 'Lines';
                repeater(Control73314)
                {
                    Editable = false;
                    field(PeriodStart; Rec."Period Start")
                    {
                        Caption = 'Period Start';
                        ToolTip = 'Specifies the Date.';
                    }
                    field(PeriodName; Rec."Period Name")
                    {
                        Caption = 'Period Name';
                        ToolTip = 'Specifies the Day.';
                    }
                    field(PurchaseAmount_G2; PurchaseAmount_G)
                    {
                        AutoFormatExpression = CurrencyCode_G;
                        BlankZero = true;
                        Caption = 'Purchase Amount';
                        DecimalPlaces = 2 : 2;
                        ToolTip = 'Specifies the value of the Purchase Amount field.';
                    }
                    field(CurrencyPurchase_G2; CurrencyPurchase_G)
                    {
                        AutoFormatExpression = CurrencyCode_G;
                        BlankZero = true;
                        Caption = 'Currency Purchase';
                        DecimalPlaces = 2 : 2;
                        ToolTip = 'Specifies the value of the Currency Purchase field.';
                    }
                    field(Difference_G2; Difference_G)
                    {
                        AutoFormatExpression = CurrencyCode_G;
                        BlankZero = true;
                        Caption = 'Difference';
                        DecimalPlaces = 2 : 2;
                        ToolTip = 'Specifies the value of the Difference field.';
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcQuantities(Rec."Period Start", Rec."Period End", PurchaseAmount_G, CurrencyPurchase_G, Difference_G);
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(PeriodPageManagement.FindDate(CopyStr(Which, 1, 3), Rec, ItemPeriodLength));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(PeriodPageManagement.NextDate(Steps, Rec, ItemPeriodLength));
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        PeriodStart_G := CalcDate('<-2M>', WorkDate());
        UpdateSubForm();
        if Rec.FindFirst() then;
    end;

    var
        PeriodPageManagement: Codeunit PeriodPageManagement;
        ItemPeriodLength: Enum "Analysis Period Type";
        AmountType: Enum "BET FN Curr Plan Amount Type";
        PeriodType: Enum "Analysis Period Type";
        CurrencyCode_G: Code[10];
        PeriodStart_G: Date;
        BankAccount_G: Code[10];
        BankAccountName_G: Text[100];
        PurchaseAmount_G: Decimal;
        CurrencyPurchase_G: Decimal;
        Difference_G: Decimal;

    /// <summary>
    /// Set.
    /// </summary>
    /// <param name="NewItemPeriodLength">Integer.</param>
    /// <param name="NewAmountType">Enum "BET FN Curr Plan Amount Type".</param>
    internal procedure Set(NewItemPeriodLength: Enum "Analysis Period Type"; NewAmountType: Enum "BET FN Curr Plan Amount Type")
    begin
        ItemPeriodLength := NewItemPeriodLength;
        AmountType := NewAmountType;
        CurrPage.Update(false);
    end;

    local procedure CalcQuantities(PeriodStart_P: Date; PeriodEnd_P: Date; var AmountPurchase_P: Decimal; var CurrencyPurchase_P: Decimal; var Difference_P: Decimal)
    var
        PurchaseLine_LT: Record "Purchase Line";
        BETFNCurrencyPurchase: Record "BET FN Currency Plan Purchase";
    begin
        //Bestellung Bedarf
        Clear(AmountPurchase_P);
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", Type, "Expected Receipt Date");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("BET FN Due Date", PeriodStart_P, PeriodEnd_P);
        //PurchaseLine_LT.SetRange("Expected Receipt Date", PeriodStart_P, PeriodEnd_P);
        if CurrencyCode_G <> '' then
            PurchaseLine_LT.SetRange("Currency Code", CurrencyCode_G);

        if not PurchaseLine_LT.IsEmpty() then begin
            PurchaseLine_LT.CalcSums("Amount Including VAT");
            AmountPurchase_P := PurchaseLine_LT."Amount Including VAT";
        end;

        //Währungskauf
        Clear(CurrencyPurchase_P);
        BETFNCurrencyPurchase.Reset();
        if BankAccount_G <> '' then
            BETFNCurrencyPurchase.SetRange("Bank Account", BankAccount_G);

        if CurrencyCode_G <> '' then
            BETFNCurrencyPurchase.SetRange(Currency, CurrencyCode_G);
        BETFNCurrencyPurchase.SetRange(Date, PeriodStart_P, PeriodEnd_P);
        if not BETFNCurrencyPurchase.IsEmpty() then begin
            BETFNCurrencyPurchase.CalcSums(Amount);
            CurrencyPurchase_P := BETFNCurrencyPurchase.Amount;
        end;

        Difference_P := AmountPurchase_P - CurrencyPurchase_P;
    end;

    // local procedure "---cm_f---"()
    // begin
    // end;

    local procedure DayPeriodTypeOnValidate()
    begin
        DayPeriodTypeOnPush();
    end;

    local procedure WeekPeriodTypeOnValidate()
    begin
        WeekPeriodTypeOnPush();
    end;

    local procedure MonthPeriodTypeOnValidate()
    begin
        MonthPeriodTypeOnPush();
    end;

    local procedure QuarterPeriodTypeOnValidate()
    begin
        QuarterPeriodTypeOnPush();
    end;

    local procedure YearPeriodTypeOnValidate()
    begin
        YearPeriodTypeOnPush();
    end;

    local procedure PeriodPeriodTypeOnValidate()
    begin
        PeriodPeriodTypeOnPush();
    end;

    local procedure PeriodStartOnValidate()
    begin
        DayPeriodTypeOnPush();
    end;

    local procedure CurrencyOnValidate()
    begin
        DayPeriodTypeOnPush();
    end;

    local procedure BankAccountOnValidate()
    begin
        DayPeriodTypeOnPush();
    end;

    local procedure DayPeriodTypeOnPush()
    begin
        UpdateSubForm();
    end;

    local procedure WeekPeriodTypeOnPush()
    begin
        UpdateSubForm();
    end;

    local procedure MonthPeriodTypeOnPush()
    begin
        UpdateSubForm();
    end;

    local procedure QuarterPeriodTypeOnPush()
    begin
        UpdateSubForm();
    end;

    local procedure YearPeriodTypeOnPush()
    begin
        UpdateSubForm();
    end;

    local procedure PeriodPeriodTypeOnPush()
    begin
        UpdateSubForm();
    end;

    local procedure UpdateSubForm()
    begin
        Rec.SetFilter("Period Start", '%1..', PeriodStart_G);
        Set(PeriodType, AmountType);
    end;
}

