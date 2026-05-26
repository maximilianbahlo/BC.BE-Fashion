#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594451 "BET FD Create Division"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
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
        CreateDivision(BETFNDivision, '1', 'Apparel');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '2', 'Shoes');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '3', 'Accessories');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '4', 'Hardware');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '6', 'Assortments');
        Clear(BETFNDivision);
        CreateDivision(BETFNDivision, '9', 'Ingredients');
    end;
}