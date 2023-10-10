codeunit 50513 "BET FN Create Division"
{
    trigger OnRun()
    begin
        CreateDivisions();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo divisions
    /// </summary>
    /// <param name="BETFNDivision"></param>
    /// <param name="DivisionCode"></param>
    /// <param name="DivisionDescription"></param>
    local procedure CreateDivision(var BETFNDivision: Record "BET FN Division"; DivisionCode: Code[10]; DivisionDescription: Text[30])
    begin
        BETFNDivision.Init();
        BETFNDivision.Code := DivisionCode;
        BETFNDivision.Description := DivisionDescription;
        BETFNDivision.Insert(true);
    end;

    /// <summary>
    /// Creates fashion divisions
    /// </summary>
    local procedure CreateDivisions()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNDivision: Record "BET FN Division";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Division used" := true;
        BETFNFashionSetup.Modify();

        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '1', 'Bekleidung');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '2', 'Schuhe');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '3', 'Accesoires');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '4', 'Hartwaren');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '6', 'Sortimente');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '9', 'Zutaten');
    end;
}