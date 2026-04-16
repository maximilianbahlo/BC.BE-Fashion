/// <summary>
/// Codeunit BET FN Unit Cost Mgt. (ID 5079351).
/// </summary>
codeunit 5079351 "BET FN Unit Cost Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Providing Setup" = r,
                      tabledata "BET FN Std Unit Cost" = r,
                      tabledata "Item" = r;

    /// <summary>
    /// GetFNUnitCosts.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ColorCode">Code[20].</param>
    /// <param name="VariantCode">Code[20].</param>
    /// <param name="Startdate">Date.</param>
    /// <param name="Season">Code[20].</param>
    /// <param name="BETFNStandardUnitCost">VAR Record "BET FN Std Unit Cost".</param>
    /// <returns>Return value of type Boolean.</returns>
    internal procedure GetFNUnitCosts(ItemNo: Code[20]; ColorCode: Code[35]; VariantCode: Code[10]; Startdate: Date; Season: Code[20]; var BETFNStdUnitCost: Record "BET FN Std Unit Cost"): Boolean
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
        BETFNStdUnitCost.Reset();
        BETFNStdUnitCost.SetRange(Type, BETFNProvidingSetup."Unit Cost Type");
        BETFNStdUnitCost.SetRange("Item No.", ItemNo);
        BETFNStdUnitCost.SetFilter("Unit Cost (LCY)", '>%1', 0);
        case BETFNProvidingSetup."Unit Cost Type" of
            BETFNProvidingSetup."Unit Cost Type"::Date:
                BETFNStdUnitCost.SetFilter("Start Date", '%1|..%2', 0D, Startdate);
            BETFNProvidingSetup."Unit Cost Type"::Season:
                BETFNStdUnitCost.SetRange("Season Code", Season);
        end;

        if ColorCode <> '' then
            BETFNStdUnitCost.SetRange("Colour Code", ColorCode);

        BETFNStdUnitCost.SetRange("Variant Code", VariantCode);

        //Variante
        //Farbe
        //Artikel
        if BETFNStdUnitCost.IsEmpty() then begin
            BETFNStdUnitCost.SetRange("Variant Code");
            if BETFNStdUnitCost.IsEmpty() then begin
                BETFNStdUnitCost.SetRange("Colour Code");
                if BETFNStdUnitCost.IsEmpty() then
                    exit(false);
            end
        end;

        exit(BETFNStdUnitCost.FindFirst() and (BETFNStdUnitCost."Unit Cost (LCY)" > 0));
    end;

    /// <summary>
    /// ExistsFNUnitCosts.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure ExistsFNUnitCosts(): Boolean
    var
        BETFNStdUnitCost: Record "BET FN Std Unit Cost";
    begin
        BETFNStdUnitCost.Reset();
        exit(not BETFNStdUnitCost.IsEmpty())
    end;
}