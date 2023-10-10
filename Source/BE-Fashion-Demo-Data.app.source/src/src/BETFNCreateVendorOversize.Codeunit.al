codeunit 50542 "BET FN Create Vendor Oversize"
{
    trigger OnRun()
    begin
        CreateVendorOversizes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo vendor oversizes
    /// </summary>
    /// <param name="BETFNVendorOversizes"></param>
    /// <param name="VendorNo"></param>
    /// <param name="SizeRun"></param>
    /// <param name="Size"></param>
    /// <param name="OversizeCharge"></param>
    local procedure CreateVendorOversizes(var BETFNVendorOversizes: Record "BET FN Vendor Oversizes";
    VendorNo: Code[20]; SizeRun: Code[10]; Size: Code[10]; OversizeCharge: Decimal)
    begin
        BETFNVendorOversizes.Init();
        BETFNVendorOversizes."Vendor No." := VendorNo;
        BETFNVendorOversizes."Size Run" := SizeRun;
        BETFNVendorOversizes.Size := Size;
        BETFNVendorOversizes."Oversize Charge %" := OversizeCharge;
        BETFNVendorOversizes.Insert(true);
    end;

    /// <summary>
    /// Creates fashion vendor oversizes
    /// </summary>
    local procedure CreateVendorOversizes()
    var
        BETFNVendorOversizes: Record "BET FN Vendor Oversizes";
    begin
        Clear(BETFNVendorOversizes);
        CreateVendorOversizes(BETFNVendorOversizes, '70001', '', '', 0.00);
        Clear(BETFNVendorOversizes);
        CreateVendorOversizes(BETFNVendorOversizes, '70014', 'DG', '44', 10.00);
        Clear(BETFNVendorOversizes);
        CreateVendorOversizes(BETFNVendorOversizes, '70014', 'DG', '46', 10.00);
        Clear(BETFNVendorOversizes);
        CreateVendorOversizes(BETFNVendorOversizes, '70014', 'DG', '48', 10.00);
    end;

}