codeunit 50513 "BET FN Create Division"
{
    trigger OnRun()
    begin
        CreateDivisions();
    end;

    /// <summary>
    /// creates BE-Fashion Demo Divisions
    /// </summary>
    local procedure CreateDivisionsFNDemo(var BETFNDivision: Record "BET FN Division"; DivisionCode: Code[10]; DivisionDescription: Text[30])
    begin
        BETFNDivision.Init();
        BETFNDivision.Code := DivisionCode;
        BETFNDivision.Description := DivisionDescription;
        BETFNDivision.Insert(true);
    end;

    /// <summary>
    /// Create Divisions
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
        CreateDivisionsFNDemo(BETFNDivision, '1', 'Bekleidung');
        Clear(BETFNDivision);
        CreateDivisionsFNDemo(BETFNDivision, '2', 'Schuhe');
        Clear(BETFNDivision);
        CreateDivisionsFNDemo(BETFNDivision, '3', 'Accesoires');
        Clear(BETFNDivision);
        CreateDivisionsFNDemo(BETFNDivision, '4', 'Hartwaren');
        Clear(BETFNDivision);
        CreateDivisionsFNDemo(BETFNDivision, '6', 'Sortimente');
        Clear(BETFNDivision);
        CreateDivisionsFNDemo(BETFNDivision, '9', 'Zutaten');
    end;
}