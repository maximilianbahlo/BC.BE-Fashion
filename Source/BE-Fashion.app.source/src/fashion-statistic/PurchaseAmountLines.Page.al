page 5079416 "Purchase Amount Lines"
{
    Caption = 'Purchase Amount Lines';
    PageType = ListPart;
    SourceTable = Date;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Period Start"; "Period Start")
                {
                    Caption = 'Period Start';
                }
                field("Period Name"; "Period Name")
                {
                    Caption = 'Period Name';
                }
                field("Due Amount Purch. Order (LCY)"; FashionStatistic_GT."Due Amount Purch. Order (LCY)")
                {
                    AutoFormatType = 1;
                    BlankZero = true;
                    Caption = 'Outst. Purch .Orderamount (LCY) per Due Date';
                    DrillDown = true;

                    trigger OnDrillDown()
                    begin
                        ShowOrder();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        DefDateFilter();
        FashionStatistic_GT.CalcFields("Due Amount Purch. Order (LCY)");
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(PeriodenFormMgmt_GC.FindDate(Which, Rec, OrigPeriodLength_G));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(PeriodenFormMgmt_GC.NextDate(Steps, Rec, OrigPeriodLength_G));
    end;

    trigger OnOpenPage()
    begin
        Reset();
    end;

    var
        PurchaseLine_GT: Record "Purchase Line";
        FashionStatistic_GT: Record "Fashion Statistic";
        PeriodenFormMgmt_GC: Codeunit PeriodFormManagement;
        OrigPeriodLength_G: Option Day,Week,Month,Quarter,Year,AccountingPeriod;
        AmountType_G: Option "Net Change","Balance to Date";

    [Scope('OnPrem')]
    procedure Def(var NewFashionStatistic_PT: Record "Fashion Statistic"; NewOrigPeriodLength_P: Integer; NewAmountType_P: Option "Net Change","Balance to Date")
    begin
        FashionStatistic_GT.Copy(NewFashionStatistic_PT);
        OrigPeriodLength_G := NewOrigPeriodLength_P;
        AmountType_G := NewAmountType_P;
        CurrPage.Update(false);
    end;

    local procedure ShowOrder()
    begin
        DefDateFilter();
        PurchaseLine_GT.Reset();
        PurchaseLine_GT.SetCurrentKey("Document Type", Type, "Expected Receipt Date");
        //statt: PurchaseLine_GT.SETCURRENTKEY("Document Type",Type,"Expected Receipt Date","Location Code","Item Category Code");
        PurchaseLine_GT.SetRange("Document Type", PurchaseLine_GT."Document Type"::Order);
        PurchaseLine_GT.SetRange(Type, PurchaseLine_GT.Type::Item);
        PurchaseLine_GT.SetFilter("Net Outstanding Amount (LCY)", '<>0');
        if FashionStatistic_GT.GetFilter(ItemCatFT) <> '' then
            PurchaseLine_GT.SetFilter("Item Category Code", FashionStatistic_GT.GetFilter(ItemCatFT));
        if FashionStatistic_GT.GetFilter(PurchFT) <> '' then
            PurchaseLine_GT.SetFilter("Purchaser Code", FashionStatistic_GT.GetFilter(PurchFT));
        if FashionStatistic_GT.GetFilter(VendorFT) <> '' then
            PurchaseLine_GT.SetFilter("Buy-from Vendor No.", FashionStatistic_GT.GetFilter(VendorFT));

        PurchaseLine_GT.SetFilter("Expected Receipt Date", FashionStatistic_GT.GetFilter(DateFT));
        Page.Run(0, PurchaseLine_GT)
    end;

    local procedure DefDateFilter()
    begin
        if AmountType_G = AmountType_G::"Net Change" then
            FashionStatistic_GT.SetRange(DateFT, "Period Start", "Period End")
        else
            FashionStatistic_GT.SetRange(DateFT, 0D, "Period End");
    end;
}

