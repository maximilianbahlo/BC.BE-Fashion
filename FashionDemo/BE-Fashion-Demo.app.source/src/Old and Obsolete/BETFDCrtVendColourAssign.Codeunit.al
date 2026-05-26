#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594434 "BET FD Crt Vend Colour Assign"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateVendorColoursAssigned();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo vendor colours assigned
    /// </summary>
    /// <param name="BETFNVendorColoursAssigned"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ColourCode"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorColourCode"></param>
    local procedure CreateVendorColourAssigned(var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; ItemNo: Code[20]; ColourCode: Code[35]; VendorNo: Code[20]; VendorColourCode: Code[35])
    begin
        BETFNVendorColoursAssigned.Init();
        BETFNVendorColoursAssigned."Item No." := ItemNo;
        BETFNVendorColoursAssigned.Validate("Colour Code", ColourCode);
        BETFNVendorColoursAssigned."Vendor No." := VendorNo;
        BETFNVendorColoursAssigned.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// Creates fashion vendor colours assigned
    /// </summary>
    local procedure CreateVendorColoursAssigned()
    var
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
    begin
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '001', '70001', '70001-WS');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '001', '70002', 'WS-HELL');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '002', '70001', '70001-GE');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '002', '70002', 'GE-NORMAL');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '003', '70002', 'TEST3');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '005', '70002', 'TEST5');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '006', '70002', 'TEST6');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '009', '70002', '009');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '019', '70001', '70001-BL');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '019', '70002', 'BL-DUNKEL');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '040', '70002', 'ROSA');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '111', '70002', 'NEW SILVER');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '102-0099', '002', '70001', '70001-GE-HE');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '009', '70014', '70014-0001');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '011', '70014', '70014_0002');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '025', '70014', '70014_0003');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '101', '70014', '70014_0004');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000042', '001', '70001', 'K-23567');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000054', '001', '70002', 'GE-NORMAL');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000055', '002', '70001', 'K-1254');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000055', '009', '70001', 'K-8147');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000059', '019', '70001', 'K-5621');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000059', '025', '70001', 'K-4444');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000059', '030', '70001', '70001');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000063', '005', '70001', '0815-6');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000063', '005', '70002', '4711');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000064', '017', '70014', '70014_0005');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000067', '001', 'K00060', '908');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000068', '000', 'K00040', '0920');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000068', '001', 'K00040', '6221');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000068', '002', 'K00040', '6905');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000069', '006', 'K00050', 'X49');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000069', '017', 'K00050', 'X46');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000070', '012', 'K00070', '72');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000070', '019', 'K00070', '10');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000071', '001', 'K00080', '001');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000071', '002', 'K00080', '002');
    end;
}