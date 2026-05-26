#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594471 "BET FD Create Rounded Price"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateRoundedPrices();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo rounded prices headers
    /// </summary>
    /// <param name="BETFNRoundedPricesHeader"></param>
    /// <param name="RoundedPriceCode"></param>
    /// <param name="RoundedPriceDescription"></param>
    /// <param name="RoundedPriceDate"></param>
    /// <param name="RoundedPriceCurrencyCode"></param>
    local procedure CreateRoundedPricesHeader(var BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header"; RoundedPriceCode: Code[10]; RoundedPriceDescription: Text[30]; RoundedPriceDate: Date; RoundedPriceCurrencyCode: Code[10])
    begin
        BETFNRoundedPricesHeader.Init();
        BETFNRoundedPricesHeader.Validate(Code, RoundedPriceCode);
        BETFNRoundedPricesHeader.Description := RoundedPriceDescription;
        BETFNRoundedPricesHeader.Date := RoundedPriceDate;
        BETFNRoundedPricesHeader."Currency Code" := RoundedPriceCurrencyCode;
        BETFNRoundedPricesHeader.Insert(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo rounded prices lines
    /// </summary>
    /// <param name="BETFNRoundedPricesLine"></param>
    /// <param name="RoundedPriceCode"></param>
    /// <param name="RoundedPriceLineNo"></param>
    /// <param name="RoundedPriceTo"></param>
    /// <param name="RoundedPriceOnLabel"></param>
    local procedure CreateRoundedPricesLine(var BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line"; RoundedPriceCode: Code[10]; RoundedPriceLineNo: Integer; RoundedPriceTo: Decimal; RoundedPriceOnLabel: Decimal)
    begin
        BETFNRoundedPricesLine.Init();
        BETFNRoundedPricesLine."Rounded Price Code" := RoundedPriceCode;
        BETFNRoundedPricesLine."Line No." := RoundedPriceLineNo;
        BETFNRoundedPricesLine."Price To" := RoundedPriceTo;
        BETFNRoundedPricesLine."Price On Label" := RoundedPriceOnLabel;
        BETFNRoundedPricesLine.Insert(true);
    end;

    /// <summary>
    /// Creates fashion rounded prices
    /// </summary>
    local procedure CreateRoundedPrices()
    var
        BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header";
        BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line";
    begin
        Clear(BETFNRoundedPricesHeader);
        CreateRoundedPricesHeader(BETFNRoundedPricesHeader, 'EUR', 'Euro', 20190101D, '');
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 10000, 6.00, 5.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 20000, 7.00, 6.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 30000, 8.00, 7.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 40000, 9.00, 8.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 50000, 10.00, 9.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 60000, 11.00, 10.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 70000, 12.00, 11.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 80000, 13.00, 12.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 90000, 15.00, 14.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 100000, 16.00, 15.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 110000, 18.00, 17.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 120000, 19.00, 18.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 130000, 20.00, 19.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 140000, 23.00, 22.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 150000, 25.00, 24.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 160000, 26.00, 25.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 170000, 28.00, 27.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 180000, 30.00, 29.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 190000, 32.00, 31.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 200000, 33.00, 32.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 210000, 35.00, 34.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 220000, 38.00, 37.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 230000, 40.00, 39.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 240000, 42.00, 41.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 250000, 43.00, 42.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 260000, 45.00, 44.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 270000, 49.00, 48.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 280000, 50.00, 49.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 290000, 53.00, 52.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 300000, 55.00, 54.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 310000, 56.00, 55.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 320000, 60.00, 59.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 330000, 65.00, 64.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 340000, 69.00, 68.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 350000, 70.00, 69.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 360000, 75.00, 74.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 370000, 80.00, 79.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 380000, 85.00, 84.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 390000, 90.00, 89.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 400000, 95.00, 94.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 410000, 100.00, 99.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 420000, 110.00, 109.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 430000, 120.00, 119.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 440000, 130.00, 129.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 450000, 140.00, 139.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 460000, 150.00, 149.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 470000, 160.00, 159.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 480000, 170.00, 169.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 490000, 180.00, 179.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 500000, 190.00, 189.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 510000, 200.00, 199.90);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 520000, 225.00, 224.50);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 530000, 250.00, 249.50);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 540000, 275.00, 274.50);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 550000, 300.00, 299.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 560000, 350.00, 349.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 570000, 400.00, 399.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 580000, 450.00, 449.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'EUR', 590000, 500.00, 499.00);
        Clear(BETFNRoundedPricesLine);

        Clear(BETFNRoundedPricesHeader);
        CreateRoundedPricesHeader(BETFNRoundedPricesHeader, 'CHF', 'Swiss franc', 20190101D, 'CHF');
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 10000, 6.00, 5.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 20000, 7.00, 6.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 30000, 8.00, 7.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 40000, 9.00, 8.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 50000, 10.00, 9.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 60000, 11.00, 10.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 70000, 12.00, 11.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 80000, 13.00, 12.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 90000, 15.00, 14.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 100000, 16.00, 15.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 110000, 18.00, 17.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 120000, 19.00, 18.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 130000, 20.00, 19.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 140000, 23.00, 22.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 150000, 25.00, 24.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 160000, 26.00, 25.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 170000, 28.00, 27.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 180000, 30.00, 29.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 190000, 32.00, 31.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 200000, 33.00, 32.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 210000, 35.00, 34.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 220000, 38.00, 37.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 230000, 40.00, 39.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 240000, 42.00, 41.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 250000, 43.00, 42.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 260000, 45.00, 44.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 270000, 49.00, 48.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 280000, 50.00, 49.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 290000, 53.00, 52.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 300000, 55.00, 54.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 310000, 56.00, 55.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 320000, 60.00, 59.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 330000, 65.00, 64.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 340000, 69.00, 68.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 350000, 70.00, 69.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 360000, 75.00, 74.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 370000, 80.00, 79.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 380000, 85.00, 84.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 390000, 90.00, 89.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 400000, 95.00, 94.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 410000, 100.00, 99.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 420000, 110.00, 109.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 430000, 120.00, 119.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 440000, 130.00, 129.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 450000, 140.00, 139.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 460000, 150.00, 149.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 470000, 160.00, 159.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 480000, 170.00, 169.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 490000, 180.00, 179.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 500000, 190.00, 189.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 510000, 200.00, 199.95);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 520000, 225.00, 224.50);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 530000, 250.00, 249.50);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 540000, 275.00, 274.50);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 550000, 300.00, 299.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 560000, 350.00, 349.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 570000, 400.00, 399.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 580000, 450.00, 449.00);
        Clear(BETFNRoundedPricesLine);
        CreateRoundedPricesLine(BETFNRoundedPricesLine, 'CHF', 590000, 500.00, 499.00);
    end;
}