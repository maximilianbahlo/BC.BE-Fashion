#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594433 "BET FD Create Vendor Colour"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateVendorColours();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo vendor colours
    /// </summary>
    /// <param name="BETFNVendorColour"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="ColourCode"></param>
    local procedure CreateVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; VendorNo: Code[20]; VendorColourCode: Code[35]; ColourCode: Code[35])
    begin
        BETFNVendorColour.Init();
        BETFNVendorColour."Vendor No." := VendorNo;
        BETFNVendorColour.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColour.Validate("Colour Code", ColourCode);
        BETFNVendorColour.Insert(true);
    end;

    /// <summary>
    /// Creates fashion vendor colours
    /// </summary>
    local procedure CreateVendorColours()
    var
        BETFNVendorColour: Record "BET FN Vendor Colour";
    begin
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '003', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '004', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '009', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '010', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '012', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '014', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '026', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '039', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-123', 'K-123');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-1254', '002');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-23567', '001');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-2547', '004');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-4444', '025');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-5621', '019');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-6135', '012');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-8147', '009');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-9757', '003');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'T99GG', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '81288', '991', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '005', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '018', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '021', '012');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '030', '012');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '099', '012');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '221', '013');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '222', '004');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '251', '015');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '302', '100');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '342', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '346', '013');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '397', '013');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '640', '012');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '702', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '703', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '740', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '744', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '747', '013');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '750', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '768', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '901', '019');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '908', '013');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '919', '011');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '920', '019');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '927', '013');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '997', '017');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '998', '011');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00100', '000', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00100', '001', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00100', '002', '');
    end;
}