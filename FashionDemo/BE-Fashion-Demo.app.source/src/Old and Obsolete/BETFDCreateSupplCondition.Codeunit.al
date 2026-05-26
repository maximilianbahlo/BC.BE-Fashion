#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594430 "BET FD Create Suppl. Condition"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateSupplierConditions();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo supplier conditions
    /// </summary>
    /// <param name="BETFNSupplierCondition"></param>
    /// <param name="Type"></param>
    /// <param name="SourceNo"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="PaymentTermsCode"></param>
    /// <param name="Season"></param>
    /// <param name="ReducingType"></param>
    /// <param name="Reduce1"></param>
    /// <param name="Reduce2"></param>
    /// <param name="Reduce3"></param>
    /// <param name="Reduce4"></param>
    /// <param name="Reduce5"></param>
    /// <param name="ValutaDays"></param>
    /// <param name="FixedDueDate"></param>
    /// <param name="WholeReduce"></param>
    /// <param name="VendorLabelling"></param>
    local procedure CreateSupplierCondition(var BETFNSupplierCondition: Record "BET FN Supplier Condition"; Type: Option; SourceNo: Code[20];
    Code: Code[10]; Description: Text[30]; PaymentTermsCode: Code[10]; Season: Code[10]; ReducingType: Option; Reduce1: Decimal;
    Reduce2: Decimal; Reduce3: Decimal; Reduce4: Decimal; Reduce5: Decimal; ValutaDays: Integer; FixedDueDate: Date;
    WholeReduce: Decimal; VendorLabelling: Boolean)
    begin
        BETFNSupplierCondition.Init();
        BETFNSupplierCondition.Type := Type;
        BETFNSupplierCondition."Source No." := SourceNo;
        BETFNSupplierCondition.Code := Code;
        BETFNSupplierCondition.Description := Description;
        BETFNSupplierCondition.Validate("Payment Terms Code", PaymentTermsCode);
        BETFNSupplierCondition.Season := Season;
        BETFNSupplierCondition.Validate("Reducing Type", ReducingType);
        BETFNSupplierCondition.Validate("1. Reduce %", Reduce1);
        BETFNSupplierCondition.Validate("2. Reduce %", Reduce2);
        BETFNSupplierCondition.Validate("3. Reduce %", Reduce3);
        BETFNSupplierCondition.Validate("4. Reduce %", Reduce4);
        BETFNSupplierCondition.Validate("5. Reduce %", Reduce5);
        BETFNSupplierCondition.Validate("Valuta Days", ValutaDays);
        BETFNSupplierCondition.Validate("Fixed Due Date", FixedDueDate);
        BETFNSupplierCondition.Validate("Whole Reduce %", WholeReduce);
        BETFNSupplierCondition."Vendor Labelling" := VendorLabelling;
        BETFNSupplierCondition.Insert(true);
    end;

    /// <summary>
    /// Creates fashion supplier conditions
    /// </summary>
    local procedure CreateSupplierConditions()
    var
        BETFNSupplierCondition: Record "BET FN Supplier Condition";
    begin
        Clear(BETFNSupplierCondition);
        CreateSupplierCondition(BETFNSupplierCondition, 0, '70009', '1', 'Test', '', '10/1', 1, 2.0, 2.0, 0.0, 0.0, 0.0, 0, Today(), 3.96, false);
        Clear(BETFNSupplierCondition);
        CreateSupplierCondition(BETFNSupplierCondition, 0, '70033', '001', 'Standard condition', '', '19/01', 1, 5.0, 2.0, 0.0, 0.0, 0.0, 0, Today(), 6.9, true);
        Clear(BETFNSupplierCondition);
        CreateSupplierCondition(BETFNSupplierCondition, 1, '10200', '01', 'Discounts for 16/02', '', '16/02', 1, 2.0, 3.5, 0.0, 0.0, 0.0, 0, Today(), 5.43, true);
    end;
}