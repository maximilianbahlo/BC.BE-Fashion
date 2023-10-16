codeunit 50540 "BET FN Create Vendor Colour"
{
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
    /// <param name="VendorColourDescription"></param>
    /// <param name="ColourCode"></param>
    /// <param name="EditStatisticColourCode"></param>
    local procedure CreateVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; VendorNo: Code[20];
    VendorColourCode: Code[35]; VendorColourDescription: Text[50]; ColourCode: Code[35]; EditStatisticColourCode: Code[10])
    begin
        BETFNVendorColour.Init();
        BETFNVendorColour."Vendor No." := VendorNo;
        BETFNVendorColour.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColour."Vendor Colour Description 2" := VendorColourDescription;
        BETFNVendorColour.Validate("Colour Code", ColourCode);
        BETFNVendorColour."Edit Statistic Colour Code" := EditStatisticColourCode;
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
        CreateVendorColour(BETFNVendorColour, '70014', '003', 'beige', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '004', 'lindgrün', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '009', 'rot', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '010', 'weinrot', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '012', 'grün', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '014', 'kakao', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '017', 'grau', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '026', 'erbse', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70014', '039', 'marine', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-123', '', 'K-123', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-1254', 'yellow', '002', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-23567', 'white', '001', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-2547', 'green', '004', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-4444', 'oliv with stripes', '025', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-5621', 'black', '019', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-6135', 'blue', '012', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-8147', 'red', '009', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'K-9757', 'sand', '003', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '70001', 'T99GG', 'Gretzky Grey', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, '81288', '991', 'Rot', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '005', 'grau/mint', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '018', 'grau/blaugrau', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '021', 'blau/orange', '012', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '030', 'blau/grau', '012', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '099', 'blau/schwarz', '012', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '221', 'royal/orange', '013', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '222', 'limone/orange', '004', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '251', 'espresso/beere', '015', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '302', 'jeans/limone', '100', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '342', 'asphalt/grün', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '346', 'dklbraun/bordeaux', '013', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '397', 'dklblau/schiefer', '013', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '640', 'blau', '012', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '702', 'anthrazit/limone', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '703', 'schiefer/kiwi', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '740', 'anthrazit/rot', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '744', 'schiefer/rost', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '747', 'dklblau/bordeaux', '013', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '750', 'anthrazit/gelb', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '768', 'anthrazit/türkis', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '901', 'schwarz/rot', '019', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '908', 'navy/mint', '013', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '919', 'türkis/orange', '011', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '920', 'schwarz/orange', '019', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '927', 'navy/graphit', '013', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '997', 'schiefer', '017', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00060', '998', 'türkis/schwarz', '011', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00100', '000', 'ohne Farbangabe', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00100', '001', 'WEISS /WHITE', '', '');
        Clear(BETFNVendorColour);
        CreateVendorColour(BETFNVendorColour, 'K00100', '002', '', '', '');
    end;
}