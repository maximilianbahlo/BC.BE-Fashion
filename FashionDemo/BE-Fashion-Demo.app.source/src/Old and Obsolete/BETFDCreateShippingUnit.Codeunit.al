#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0137
#pragma warning disable AA0247
codeunit 5594478 "BET FD Create Shipping Unit"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateShippingUnits();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo shipping units
    /// </summary>
    /// <param name="BETFNShippingUnit"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="Length"></param>
    /// <param name="Width"></param>
    /// <param name="Height"></param>
    /// <param name="WeightKG"></param>
    /// <param name="Volume"></param>
    /// <param name="TypeofCalculation"></param>
    /// <param name="BasisofCalculation"></param>
    local procedure CreateShippingUnit(var BETFNShippingUnit: Record "BET FN Shipping Unit"; Code: Code[10]; Description: Text[30];
    Length: Decimal; Width: Decimal; Height: Decimal; WeightKG: Decimal; Volume: Decimal; TypeofCalculation: Option; BasisofCalculation: Option)
    begin
        BETFNShippingUnit.Init();
        BETFNShippingUnit.Code := Code;
        BETFNShippingUnit.Description := Description;
        BETFNShippingUnit.Validate("Length (inside) cm", Length);
        BETFNShippingUnit.Validate("Width (inside) cm", Width);
        BETFNShippingUnit.Validate("Height (inside) cm", Height);
        BETFNShippingUnit."Weight kg" := WeightKG;
        BETFNShippingUnit.Volume := Volume;
        // BETFNShippingUnit."Type of Calculation" := TypeofCalculation;
        // BETFNShippingUnit."Basis of Calculation" := BasisofCalculation;
        BETFNShippingUnit.Insert(true);
    end;

    /// <summary>
    /// Creates fashion shipping units
    /// </summary>
    local procedure CreateShippingUnits()
    var
        BETFNShippingUnit: Record "BET FN Shipping Unit";
    begin
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '001', 'Package 1 Small', 20.00, 30.00, 40.00, 0.20, 0.02400, 0, 0);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '002', 'Package 2 Medium', 30.00, 50.00, 60.00, 0.35, 0.09000, 0, 0);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '003', 'Package 3 Large', 40.00, 60.00, 80.00, 0.55, 0.19200, 0, 0);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '010', 'Euro Pallet', 120.00, 80.00, 100.00, 8.00, 0.96000, 1, 1);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '020', 'Clothing Box with Bar', 50.00, 50.00, 100.00, 7.50, 0.25000, 0, 1);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '030', 'Bag', 33.50, 43.00, 5.50, 0.50, 0.00792, 0, 0);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '080', 'Parcel', 30.00, 30.00, 30.00, 1.50, 0.02700, 2, 0);
        Clear(BETFNShippingUnit);
        CreateShippingUnit(BETFNShippingUnit, '081', 'Parcel 2', 50.00, 50.00, 50.00, 0.90, 0.12500, 2, 0);

    end;
}