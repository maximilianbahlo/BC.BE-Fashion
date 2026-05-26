#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594469 "BET FD Create Price Class Rng"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreatePriceClassClassifications();
        CreatePriceClassRanges();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo price classifications
    /// </summary>
    /// <param name="BETFNPriceClassification"></param>
    /// <param name="PriceClassCode"></param>
    /// <param name="PriceClassDesc"></param>
    local procedure CreatePriceClassification(var BETFNPriceClassification: Record "BET FN Price Classification"; PriceClassCode: Code[10]; PriceClassDesc: Text[30])
    begin
        BETFNPriceClassification.Init();
        BETFNPriceClassification.Code := PriceClassCode;
        BETFNPriceClassification.Description := PriceClassDesc;
        BETFNPriceClassification.Insert(true);
    end;

    /// <summary>
    /// Creates fashion price classifications
    /// </summary>
    local procedure CreatePriceClassClassifications()
    var
        BETFNPriceClassification: Record "BET FN Price Classification";
    begin
        Clear(BETFNPriceClassification);
        CreatePriceClassification(BETFNPriceClassification, '1', '0-50');
        Clear(BETFNPriceClassification);
        CreatePriceClassification(BETFNPriceClassification, '2', '0-200');
        Clear(BETFNPriceClassification);
        CreatePriceClassification(BETFNPriceClassification, '3', '0-300');
        Clear(BETFNPriceClassification);
        CreatePriceClassification(BETFNPriceClassification, '4', '0-600');
        Clear(BETFNPriceClassification);
        CreatePriceClassification(BETFNPriceClassification, '5', '0-1500');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo price class ranges
    /// </summary>
    /// <param name="BETFNPriceClassRngs"></param>
    /// <param name="PriceClassCode"></param>
    /// <param name="PriceClassArea"></param>
    /// <param name="FromPrice"></param>
    /// <param name="ToPrice"></param>
    /// <param name="PriceClassSign"></param>
    local procedure CreatePriceClassRanges(var BETFNPriceClassRngs: Record "BET FN Price Class Rngs"; PriceClassCode: Code[10]; PriceClassArea: Integer; FromPrice: Decimal; ToPrice: Decimal; PriceClassSign: Integer)
    begin
        BETFNPriceClassRngs.Init();
        BETFNPriceClassRngs."Price Class Code" := PriceClassCode;
        BETFNPriceClassRngs."Area" := PriceClassArea;
        BETFNPriceClassRngs."From Price" := FromPrice;
        BETFNPriceClassRngs."To Price" := ToPrice;
        BETFNPriceClassRngs."Price Class Range Sign" := Enum::"BET FN Price Class Rngs Sign".FromInteger(PriceClassSign);
        BETFNPriceClassRngs.Insert(true);
    end;

    /// <summary>
    /// Creates fashion price class ranges
    /// </summary>
    local procedure CreatePriceClassRanges()
    var
        BETFNPriceClassRngs: Record "BET FN Price Class Rngs";
    begin
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '1', 1, 0.00, 20.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '1', 2, 20.01, 40.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '1', 3, 40.01, 50.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '2', 1, 0.00, 50.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '2', 2, 50.01, 100.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '2', 3, 100.01, 150.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '2', 4, 150.01, 200.00, 3);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '3', 1, 0.00, 40.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '3', 2, 40.01, 80.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '3', 3, 80.01, 120.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '3', 4, 120.01, 160.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '3', 5, 160.01, 300.00, 3);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '4', 1, 0.00, 100.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '4', 2, 100.01, 200.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '4', 3, 200.01, 300.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '4', 4, 300.01, 350.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '4', 5, 350.01, 400.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '4', 6, 400.01, 600.00, 3);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '5', 1, 0.00, 300.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '5', 2, 300.01, 600.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '5', 3, 600.01, 900.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRanges(BETFNPriceClassRngs, '5', 4, 900.01, 1500.00, 3);
    end;
}