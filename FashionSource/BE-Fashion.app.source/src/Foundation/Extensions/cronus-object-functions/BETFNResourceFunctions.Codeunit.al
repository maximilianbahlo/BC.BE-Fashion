/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079397 "BET FN Resource Functions"
{
    Access = Public;
    Permissions = tabledata "General Ledger Setup" = r,
                    tabledata "VAT Posting Setup" = r;

    procedure CalculateUnitPriceGross_FN(var Resource: Record "Resource")
    var
        GLSetup_LT: Record "General Ledger Setup";
        VATPostingSetup_LT: Record "VAT Posting Setup";
    begin
        GLSetup_LT.Get();
        VATPostingSetup_LT.Get(Resource."BET FN VAT Bus Posting Gr Pr", Resource."VAT Prod. Posting Group");
        Resource."Unit Price" := Round(Resource."BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_LT."Unit-Amount Rounding Precision");
        Resource.Validate("Price/Profit Calculation");
    end;
}

