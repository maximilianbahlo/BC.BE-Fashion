codeunit 50527 "BET FN Create Price Class Rng"
{
    trigger OnRun()
    begin
        CreatePriceClassRanges();
    end;

    /// <summary>
    /// creates BE-Fashion Demo price classifications
    /// </summary>
    procedure CreatePriceClassificationFNDemo(var BETFNPriceClassification: Record "BET FN Price Classification"; PriceClassCode: Code[10]; PriceClassDesc: Text[30])
    begin
        BETFNPriceClassification.Init();
        BETFNPriceClassification.Code := PriceClassCode;
        BETFNPriceClassification.Description := PriceClassDesc;
        BETFNPriceClassification.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo price class ranges
    /// </summary>
    procedure CreatePriceClassRangesFNDemo(var BETFNPriceClassRngs: Record "BET FN Price Class Rngs"; PriceClassCode: Code[10]; PriceClassArea: Integer; FromPrice: Decimal; ToPrice: Decimal; PriceClassSign: Integer)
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
    /// Create Price Class Ranges
    /// </summary>
    local procedure CreatePriceClassRanges()
    var
        BETFNPriceClassification: Record "BET FN Price Classification";
        BETFNPriceClassRngs: Record "BET FN Price Class Rngs";
    begin
        Clear(BETFNPriceClassification);
        CreatePriceClassificationFNDemo(BETFNPriceClassification, '1', '0-50');
        Clear(BETFNPriceClassification);
        CreatePriceClassificationFNDemo(BETFNPriceClassification, '2', '0-200');
        Clear(BETFNPriceClassification);
        CreatePriceClassificationFNDemo(BETFNPriceClassification, '3', '0-300');
        Clear(BETFNPriceClassification);
        CreatePriceClassificationFNDemo(BETFNPriceClassification, '4', '0-600');
        Clear(BETFNPriceClassification);
        CreatePriceClassificationFNDemo(BETFNPriceClassification, '5', '0-1500');

        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '1', 1, 0.00, 20.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '1', 2, 20.01, 40.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '1', 3, 40.01, 50.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 1, 0.00, 50.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 2, 50.01, 100.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 3, 100.01, 150.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 4, 150.01, 200.00, 3);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 1, 0.00, 40.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 2, 40.01, 80.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 3, 80.01, 120.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 4, 120.01, 160.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 5, 160.01, 300.00, 3);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 1, 0.00, 100.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 2, 100.01, 200.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 3, 200.01, 300.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 4, 300.01, 350.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 5, 350.01, 400.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 6, 400.01, 600.00, 3);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 1, 0.00, 300.00, 0);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 2, 300.01, 600.00, 1);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 3, 600.01, 900.00, 2);
        Clear(BETFNPriceClassRngs);
        CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 4, 900.01, 1500.00, 3);
    end;
}