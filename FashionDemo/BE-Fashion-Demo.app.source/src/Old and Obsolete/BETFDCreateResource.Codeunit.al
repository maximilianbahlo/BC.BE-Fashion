#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594488 "BET FD Create Resource"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateResources();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo Data resource
    /// </summary>
    /// <param name="Resource"></param>
    /// <param name="No"></param>
    /// <param name="Name"></param>
    /// <param name="Type"></param>
    /// <param name="BaseUnitOfMeasure"></param>
    /// <param name="PriceProfitCalculation"></param>
    /// <param name="GenProdPostingGroup"></param>
    /// <param name="VATProductPostingGroup"></param>
    local procedure CreateResource(var Resource: Record Resource; No: Code[20]; Name: Text[100]; Type: Enum "Resource Type"; BaseUnitOfMeasure: Code[10];
                                                                                                           PriceProfitCalculation: Integer;
                                                                                                           GenProdPostingGroup: Code[20];
                                                                                                           VATProductPostingGroup: Code[20])
    begin
        Resource.Init();
        Resource.Validate("No.", No);
        Resource.Insert(true);
        Resource.Validate("Name", Name);
        Resource.Type := Type;
        Resource.Validate("Base Unit of Measure", BaseUnitOfMeasure);
        Resource.Validate("Price/Profit Calculation", PriceProfitCalculation);
        Resource.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
        Resource."VAT Prod. Posting Group" := VATProductPostingGroup;
        Resource.Modify(true);
    end;

    /// <summary>
    /// Creates fashion resources
    /// </summary>
    local procedure CreateResources()
    var
        Resource: Record Resource;
    begin
        Clear(Resource);
        CreateResource(Resource, 'FREIGHT', 'Freight', Resource.Type::Person, 'STÜCK', 0, 'HANDEL', 'VAT19');
    end;
}