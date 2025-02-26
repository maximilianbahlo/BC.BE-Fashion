/// <summary>
/// Codeunit BET FN Unit Cost Mgt. (ID 5079351).
/// </summary>
codeunit 5079351 "BET FN Unit Cost Mgt."
{
    Access = Public;

    /// <summary>
    /// GetFNUnitCost.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ColorCode">Code[20].</param>
    /// <param name="VariantCode">Code[20].</param>
    /// <param name="Startdate">Date.</param>
    /// <param name="Season">Code[20].</param>
    /// <param name="BETFNStandardUnitCost">VAR Record "BET FN Standard Unit Cost".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetFNUnitCost(ItemNo: Code[20]; ColorCode: Code[20]; VariantCode: Code[20]; Startdate: Date; Season: Code[20]; var BETFNStandardUnitCost: Record "BET FN Standard Unit Cost"): Boolean
    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit(false);

        if Item."Costing Method" <> Item."Costing Method"::Standard then
            exit(false);

        if VariantCode = '' then
            exit(false);

        BETFNProvidingSetup.Get();
        BETFNStandardUnitCost.Reset();
        BETFNStandardUnitCost.SetRange(Type, BETFNProvidingSetup."Unit Cost Type");
        BETFNStandardUnitCost.SetRange("Item No.", ItemNo);
        BETFNStandardUnitCost.SetFilter("Unit Cost (LCY)", '>%1', 0);
        case BETFNProvidingSetup."Unit Cost Type" of
            BETFNProvidingSetup."Unit Cost Type"::Date:
                BETFNStandardUnitCost.SetFilter("Start Date", '%1|..%2', 0D, Startdate);
            BETFNProvidingSetup."Unit Cost Type"::Season:
                BETFNStandardUnitCost.SetRange("Season Code", Season);
        end;

        if ColorCode <> '' then
            BETFNStandardUnitCost.SetRange("Colour Code", ColorCode);

        BETFNStandardUnitCost.SetRange("Variant Code", VariantCode);

        //Variante
        //Farbe
        //Artikel
        if BETFNStandardUnitCost.IsEmpty() then begin
            BETFNStandardUnitCost.SetRange("Variant Code");
            if BETFNStandardUnitCost.IsEmpty() then begin
                BETFNStandardUnitCost.SetRange("Colour Code");
                if BETFNStandardUnitCost.IsEmpty() then
                    exit(false);
            end
        end;

        exit(BETFNStandardUnitCost.FindFirst() and (BETFNStandardUnitCost."Unit Cost (LCY)" > 0));
    end;

    /// <summary>
    /// ExistsFNUnitCosts.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure ExistsFNUnitCosts(): Boolean
    var
        BETFNStandardUnitCost: Record "BET FN Standard Unit Cost";
    begin
        BETFNStandardUnitCost.Reset();
        exit(not BETFNStandardUnitCost.IsEmpty())
    end;
}