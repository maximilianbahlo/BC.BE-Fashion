codeunit 50541 "BET FN Crt Vend Colour Assign"
{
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
    /// <param name="ColourDescription"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="VendorColourDescription"></param>
    local procedure CreateVendorColourAssigned(var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; ItemNo: Code[20];
    ColourCode: Code[35]; ColourDescription: Text[50]; VendorNo: Code[20]; VendorColourCode: Code[35]; VendorColourDescription: Text[50])
    begin
        BETFNVendorColoursAssigned.Init();
        BETFNVendorColoursAssigned."Item No." := ItemNo;
        BETFNVendorColoursAssigned.Validate("Colour Code", ColourCode);
        BETFNVendorColoursAssigned."Vendor No." := VendorNo;
        BETFNVendorColoursAssigned.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColoursAssigned."Vendor Colour Description" := VendorColourDescription;
        BETFNVendorColoursAssigned."Colour Description" := ColourDescription;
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
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '001', '', '70001', '70001-WS', 'Standard weiss');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '001', '', '70002', 'WS-HELL', 'weiss hell');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '002', '', '70001', '70001-GE', 'Standard gelb');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '002', '', '70002', 'GE-NORMAL', 'gelb normal');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '003', 'BEIGE', '70002', 'TEST3', 'beige hell');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '005', '', '70002', 'TEST5', 'kgvzb');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '006', '', '70002', 'TEST6', 'minzgrün');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '009', 'ROT', '70002', '009', 'rot');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '019', '', '70001', '70001-BL', 'Standard schwarz');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '019', '', '70002', 'BL-DUNKEL', 'schwarz dunkel');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '040', '', '70002', 'ROSA', 'rosa');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '101-0067', '111', '', '70002', 'NEW SILVER', 'new silver');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '102-0099', '002', 'GELB', '70001', '70001-GE-HE', 'herbstgelb');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '009', 'ROT', '70014', '70014-0001', '70014-Rot');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '011', 'bleu', '70014', '70014_0002', '70014-blau');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '025', 'OLIV', '70014', '70014_0003', '70014-Olive');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '204-0020', '101', 'dark stoned', '70014', '70014_0004', '70014-dunkelgrau');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000042', '001', '', '70001', 'K-23567', 'white');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000054', '001', 'WEISS /WHITE', '70002', 'GE-NORMAL', 'gelb normal');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000055', '002', 'GELB', '70001', 'K-1254', 'yellow');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000055', '009', 'ROT', '70001', 'K-8147', 'red');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000059', '019', 'SCHWARZ', '70001', 'K-5621', 'black');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000059', '025', 'OLIV-gestreift', '70001', 'K-4444', 'oliv with stripes');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000059', '030', 'LILA', '70001', '70001', '');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000063', '005', 'ERBSE', '70001', '0815-6', 'Grün');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000063', '005', 'ERBSE', '70002', '4711', 'Heide');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000064', '017', 'GRAU', '70014', '70014_0005', '70014-Grau');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000067', '001', 'navy/mint', 'K00060', '908', 'navy/mint');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000068', '000', 'schwarz/orange', 'K00040', '0920', 'schwarz/orange');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000068', '001', 'royal/orange', 'K00040', '6221', 'royal/orange');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000068', '002', 'navy/weiß', 'K00040', '6905', 'navy/weiß');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000069', '006', 'anthrazit/grün', 'K00050', 'X49', 'anthrazit/grün');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000069', '017', 'anthrazit/grau', 'K00050', 'X46', 'anthrazit/grau');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000070', '012', 'BLUE', 'K00070', '72', 'BLUE');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000070', '019', 'BLACK', 'K00070', '10', 'BLACK');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000071', '001', 'White', 'K00080', '001', 'White');
        Clear(BETFNVendorColoursAssigned);
        CreateVendorColourAssigned(BETFNVendorColoursAssigned, '5000071', '002', 'Black', 'K00080', '002', 'Black');
    end;
}