#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594432 "BET FD Create Vendor"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateVendors();
        AddVendorTypes();
        AddUseVendorColours();
    end;

    var
        Counter: Integer;
        PreviousCurrencyCode: Code[10];

    /// <summary>
    /// Inserts CRONUS data for Vendor
    /// </summary>
    /// <param name="No"></param>
    /// <param name="Name"></param>
    /// <param name="Address"></param>
    /// <param name="PostCode"></param>
    /// <param name="City"></param>
    /// <param name="County"></param>
    /// <param name="Contact"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="CountryRegionCode"></param>
    /// <param name="VATRegistrationNo"></param>
    /// <param name="TerritoryCode"></param>
    /// <param name="LocationCode"></param>
    /// <param name="Address2"></param>
    /// <param name="GLN"></param>
    /// <param name="PurchaserCode"></param>
    /// <param name="PaymentTermsCode"></param>
    /// <param name="ShipmentMethodCode"></param>
    /// <param name="VendorPostingGroup"></param>
    /// <param name="GenBusPostingGroup"></param>
    /// <param name="EDIPartnerCode"></param>
    local procedure InsertData(var Vendor: Record Vendor; No: Code[20]; Name: Text[100]; Address: Text[100];
    PostCode: Code[20]; City: Text[30]; County: Text[30]; Contact: Text[100];
    CurrencyCode: Code[10]; CountryRegionCode: Code[10];
    VATRegistrationNo: Text[20]; TerritoryCode: Code[10];
    LocationCode: Code[10]; Address2: Text[50]; GLN: Code[13];
    PurchaserCode: Code[20]; PaymentTermsCode: Code[10];
    ShipmentMethodCode: Code[10]; VendorPostingGroup: Code[20];
    GenBusPostingGroup: Code[20]; EDIPartnerCode: Code[10])
    var
        DemoDataSetup: Record "BET FD Demo Data Setup";
    begin
        DemoDataSetup.Get();
        if CurrencyCode = DemoDataSetup."Currency Code" then
            CurrencyCode := '';

        Vendor.Init();
        Vendor.Validate("No.", No);
        Vendor.Validate(Name, Name);
        Vendor.Address := Address;
        if CountryRegionCode = DemoDataSetup."Country/Region Code" then
            Vendor.Validate("Country/Region Code", '')
        else
            Vendor.Validate("Country/Region Code", CountryRegionCode);
        Vendor."Post Code" := PostCode;
        Vendor.City := City;
        Vendor.Validate("Currency Code", CurrencyCode);
        Vendor."VAT Registration No." := VATRegistrationNo;
        Vendor.Validate(GLN, GLN);
        Vendor.Validate("Purchaser Code", PurchaserCode);
        Vendor.Validate("Payment Terms Code", PaymentTermsCode);
        Vendor."Shipment Method Code" := ShipmentMethodCode;
        Vendor."Location Code" := LocationCode;
        Vendor."Address 2" := Address2;
        Vendor.County := County;

        if PreviousCurrencyCode = CurrencyCode then
            Counter := Counter + 1
        else begin
            PreviousCurrencyCode := CurrencyCode;
            Counter := 1;
        end;
        Vendor.Priority := Counter;

        Vendor."Vendor Posting Group" := VendorPostingGroup;
        Vendor.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        Vendor."BET FN EDI Partner Code" := EDIPartnerCode;
        Vendor."Territory Code" := TerritoryCode;
        Vendor.Insert(true);

        Vendor.Validate(Contact, Contact);
        Vendor.Modify(true);
    end;

    /// <summary>
    /// CRONUS data
    /// </summary>
    local procedure CreateVendors()
    var
        Vendor: Record Vendor;
    begin
        // Germany - Leipzig
        Clear(Vendor);
        InsertData(Vendor, '70001', 'Stilvoll Mode GmbH', 'Bachstraße 21', '04109', 'Leipzig', '', 'Sophie Müller', '', 'DE', 'DE999999999', '', '01', '', '', '', '14 TAGE', 'DDP', 'INLAND', 'INLAND', '001');
        Clear(Vendor);
        InsertData(Vendor, '70002', 'Glanz und Glamour AG', 'Karl-Liebknecht-Straße 141', '04275', 'Leipzig', '', 'Laura Schneider', '', 'DE', 'DE999999999', '', '01', '', '', '', '21 TAGE', 'DDP', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70003', 'Modehaus Müller KG', 'Georg-Schwarz-Straße 140', '04179', 'Leipzig', '', '', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70005', 'Schick & Schön GmbH', 'Georg-Schumann-Straße 150', '04159', 'Leipzig', '', 'Vanessa Klein', '', 'DE', '', '', '01', '', '', '', '1M(8T)', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70007', 'Fashionista AG', 'August-Bebel-Straße', '04275', 'Leipzig', '', 'Simone Gärtner', '', 'DE', 'DE999999999', '', '01', '', '', '', '1M(8T)', 'EXW', 'INLAND', 'INLAND', 'BEDAV');
        Clear(Vendor);
        InsertData(Vendor, '70301', 'Hereiha Textil GmbH', 'Kurt-Eisner-Straße', '04275 ', 'Leipzig', '', 'Fr. Thomä', '', '', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70302', 'Fashionistas Haven KG', 'Bürgerstraße 8', '04277 ', 'Leipzig', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70303', 'Modehaus Zuber GmbH', 'Lutherplatz 14', '04318 ', 'Leipzig', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70304', 'Fashionistas Paradise AG', 'Mozartweg 20', '04158 ', 'Leipzig', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70309', 'Modehaus Zwick KG', 'Beethovenstraße 22', '04347 ', 'Leipzig', '', '', '', 'DE', '', 'NO', '', '', '', '', '', '', '', '', 'DEU');

        // Germany - Chemnitz
        Clear(Vendor);
        InsertData(Vendor, '70008', 'Eleganz Boutique GmbH', 'Schlossstraße 30', '09111', 'Chemnitz', '', 'Barbara Schneider', '', 'DE', 'DE999999999', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70009', 'Trendsetter KG', 'Bürgerplatz 12', '09247 ', 'Chemnitz', '', 'Vincent Große', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70010', 'Modekönig AG', 'Schillerweg 8', '09123 ', 'Chemnitz', '', 'Wolfgang Kruse', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70011', 'Fashion Queen GmbH', 'Goetheplatz 3', '09235 ', 'Chemnitz', '', 'Emma Mayer', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70012', 'Stilvoll Couture AG', 'Wettinerstraße 18', '09116 ', 'Chemnitz', '', 'Marie Wachmann', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70314', 'Fashionistas Place GmbH', 'Goetheplatz 15', '09114 ', 'Chemnitz', '', 'Herr Mustermann', '', 'DE', 'DE355234345', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70318', 'Modehaus Zwirner AG', 'Str. der Nationen 62', '09111', 'Chemnitz', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71000', 'Fashionistas Selection KG', 'Schlossplatz 9,', '09113 ', 'Chemnitz', '', '', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71001', 'Modehaus Zwölfer GmbH', 'Bürgerweg 18', '09235 ', 'Chemnitz', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71002', 'Fashionistas Style AG', 'Lutherallee 12', '09116 ', 'Chemnitz', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');

        // Germany - Erfurt
        Clear(Vendor);
        InsertData(Vendor, '70013', 'Modehaus Schmidt KG', 'Gutenbergstraße 5', '99089 ', 'Erfurt', '', '', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70014', 'Fashion Empire GmbH', 'Mozartweg 14', '99094 ', 'Erfurt', '', '', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', 'BEDAV');
        Clear(Vendor);
        InsertData(Vendor, '70015', 'Modeguru AG', 'Lutherplatz 9', '99096 ', 'Erfurt', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'CIF', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70016', 'Fashionista Boutique KG', 'Juri-Gagarin-Ring 1', '99084 ', 'Erfurt', '', '', '', 'DE', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70020', 'Modehaus Wagner GmbH', 'Humboldtstraße 32', '99085 ', 'Erfurt', '', '', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'FOB', 'INLAND', 'INLAND', '');

        // Germany - Munich
        Clear(Vendor);
        InsertData(Vendor, '70021', 'Fashionista Couture AG', 'Mozartstraße 8', '80336', 'München', '', '', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70022', 'Modehaus Becker KG', 'Beethovenweg 16', '80802', 'München', '', '', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70023', 'Fashionista Collection GmbH', 'Schillerplatz 7', '80539', 'München', '', 'Franziska Lorenz', '', '', '', '', '01', '', '', '', '7 TAGE', 'DDP', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70025', 'Modehaus Braun AG', 'Goetheallee 33', '80798', 'München', '', '', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor); //
        InsertData(Vendor, '70026', 'Fashionista Style KG', 'Wettinerstraße 25', '81667', 'München', '', 'Christiane Meuser', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'FOB', 'INLAND', 'INLAND', '');

        // Germany - Essen
        Clear(Vendor);
        InsertData(Vendor, '70027', 'Modehaus Schneider GmbH', 'Beethovenstraße 11', '45128', 'Essen', '', 'Andreas Baumann', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'CIF', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70028', 'Fashionista Trends AG', 'Schlossplatz 14', '45219', 'Essen', '', 'Monika Büscher', '', 'DE', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70029', 'Modehaus Fischer KG', 'Gutenbergweg 6', '45307', 'Essen', '', 'Reiner Grathwohl', '', 'DE', '', '', '01', '', '', '', '1M(8T)', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70030', 'Fashionista World GmbH', 'Goethestraße 25', '45130', 'Essen', '', 'Daniel Hartmann', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70031', 'Modehaus Weber AG', 'Bismarckplatz 3', '45476', 'Essen', '', '', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');

        // Germany - Hamburg
        Clear(Vendor);
        InsertData(Vendor, '70032', 'Fashionista Zone KG', 'Humboldtstraße 11', '20095', 'Hamburg', '', '', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70033', 'Modehaus Zimmermann GmbH', 'Bürgerplatz 17', '20144', 'Hamburg', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70034', 'Fashionistas Closet AG', 'Schlossplatz 22', '20251', 'Hamburg', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70035', 'Modehaus Ziegler KG', 'Gutenbergweg 9', '20354', 'Hamburg', '', 'Winfried Weber', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70036', 'Fashionistas Collection GmbH', 'Schillerweg 14', '20457', 'Hamburg', '', 'Claudia Peters', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');

        // Germany - Cologne
        Clear(Vendor);
        InsertData(Vendor, '70048', 'Modehaus Zink GmbH', 'Goethestraße 19', '50667', 'Köln', '', 'Markus Kranz', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70049', 'Fashionistas Emporium AG', 'Beethovenweg 28', '50823', 'Köln', '', '', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70100', 'Modehaus Zoller KG', 'Humboldtstraße 14', '51105', 'Köln', '', 'Sebastian Pranke', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70102', 'Fashionistas Gallery GmbH', 'Wettinerstraße 35', '50931', 'Köln', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '70200', 'Modehaus Zorn AG', 'Gutenbergplatz 6', '50672', 'Köln', '', '', '', 'DE', '', '', '01A', 'Gutenbergplatz 6', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');

        // Germany - Berlin
        Clear(Vendor);
        InsertData(Vendor, '71003', 'Eleganz Boutique AG', 'Alexanderplatz 15', '10178', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71004', 'Fashion Queen KG', 'Friedrichstraße 28', '10969', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71005', 'EPIC', 'Prenzlauer Allee 9', '10405', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71006', 'Herrenausstattung KG', 'Kurfürstendamm 22', '10719', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71007', 'Fashion Empire KG', 'Warschauer Straße 33', '10243', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71008', 'Accessoire KG', 'Tiergartenstraße 12', '10785', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '71009', 'TRENDY', 'Schönhauser Allee 18', '10435', 'Berlin', '', '', '', 'DE', '', '', '', 'Schönhauser Allee 18', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, '80400', 'OUTDOOR', 'Karl-Marx-Straße 25', '12043', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '90000', 'Mode-Agentur König', 'Spandauer Straße 7', '10178', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00040', 'Hempel Sportschuhe GmbH', 'Wilmersdorfer Straße 14', '10629', 'Berlin', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');

        // Germany - Sindelfingen
        Clear(Vendor);
        InsertData(Vendor, 'K00060', 'Trend Sportschuhe GmbH', 'Hohenstaufenstraße 27', '71063', 'Sindelfingen', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00100', 'Herrenhemd GmbH & Co. KG ', 'Marktplatz 14', '71065', 'Sindelfingen', '', 'Johannes Schwarz', '', 'DE', 'DE302889580', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', 'MYTIKAS');

        // Intercompany
        Clear(Vendor);
        InsertData(Vendor, 'IC_FN_AG', 'Fashion AG', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        Clear(Vendor);
        InsertData(Vendor, 'IC_FN_GMBH', 'Fashion GmbH', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');

        // EU
        Clear(Vendor);
        InsertData(Vendor, '80300', 'Fashion Trends GmbH', 'Ladestr. 2-10', 'AT-6330', 'Kufstein', '', '', '', 'AT', '', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '81142', 'Style Import-Export', 'Postfach 49', '', 'Lichtenvoorde', '', '', '', 'NL', '', '', '', 'Galileistraat 10-7131 PE', '', '', '', '', 'AUSLAND', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '81211', 'Chic GMBH', 'Postfach 106', '7600', 'Almelo', '', '', '', 'NL', '', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '70315', 'Elegance d.o.o', 'Buchungsweg 2', '04229', 'Leipzig', '', '', 'USD', 'DE', '', '', '', '', '', '', '14 TAGE', '', 'EU', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '70017', 'Elegance GMBH', 'Elisabethinergasse 22', 'A-8020', 'Graz', '', '', '', 'AT', '', '', '01A', '', '', '', '7 TAGE', 'FOB', 'AUSLAND', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '70018', 'Elegance AG/SpA', 'Via Negrelli 6', '39100', 'Bozen-Bolzano', '', '', '', 'IT', '', '', '03', '', '', '', '14 TAGE', 'FOB', 'AUSLAND', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '70004', 'Fashion Europe InterINLAND', 'Fountain Business Park - Building nr 3', 'BE-2880', 'Bornem', '', '', '', 'BE', '', '', '01A', 'C. VanKerckhovenstraat 110', '', '', '14 TAGE', 'FOB', 'AUSLAND', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00030', 'Vogue AG', 'Sirupminenstraße 3', '03131', 'Ankh Morpork', '', '', '', 'BD', '', '', '', '', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00050', 'StyleSocks d.o.o', 'Reska Cesta 14', '1330', 'Kocevje', '', '', '', 'SI', '', '', '', '', '', '', '', '', 'EU', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00070', 'Alpines S.P.A.', 'Viale E. Fermi 5', '31011', 'Asolo (TV)', '', '', '', 'IT', '', '', '', '', '', '', '', '', 'EU', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, '70300', 'IceBear GmbH', 'Hauptstraße 15', 'A-4101', 'Feldkirchen/Donau', '', 'Bert Grimmig', '', '', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'EU', 'EU', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00080', 'Fashion Textile AG', 'Im Bösch 104', '6331', 'Hünenberg', '', '', '', 'CH', '', '', '', '', '', '', '', '', 'AUSLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '70305', 'Chic Couture Spa', 'Via Roma 23', '59013', 'Montemurlo PO', '', '', '', 'IT', '', '', '', '', '', '', '', '', '', '', '');

        // International
        Clear(Vendor);
        InsertData(Vendor, '70308', 'Elite Elegance', '', '', '', '', '', '', '', '', '', '01', '', '', 'KC', '14 TAGE', 'CIF', 'INLAND', 'EXPORT', 'DEU');
        Clear(Vendor);
        InsertData(Vendor, '81332', 'Zane Zephyr', '', '', 'Karachi', '', '', 'USD', 'PK', '', '', '', 'Plot.No. 46  Sector 7-8', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '70024', 'Harmony SA', 'Via Sant Apolonia 32', 'CH-6877', 'Coldrerio', '', '', '', 'CH', '', '', '01A', '', '', '', '7 TAGE', 'FOB', 'AUSLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '70310', 'Klassy BM', '', '', 'Shen Zhen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70311', 'Glamour Textile Ltd.', 'Ningbo Road 231c', '', 'Zhuhai', '', '', '', 'CN', '', '', '', '', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70312', 'Global InterINLAND Ltd.', 'House-36, Road-18, Sector-7', '1230', 'Dhaka', '', '', '', 'BD', '', '', '', '', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '70313', 'Chic Textiles Ltd.', '23-A, Jinrun Building, No. 6019', '', 'Shen Zhen', '', '', '', 'CN', '', '', '', 'Shennan Road', '', '', '', '', '', '', '');
        Clear(Vendor);
        InsertData(Vendor, '80553', 'Opulent', 'Günesli Baglar Mah.', '34540', 'Istanbul', '', '', 'USD', 'TR', '', '', '', 'Yalcin Kores Cad.', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '80663', 'Elegant Threads Co.', 'Plot 47, Sector 7-A', '', 'Karachi', '', '', 'USD', 'PK', '', '', '', 'Tannery Zone, Korangi Ind.Area', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '80679', 'Fashion Focus Group', 'Teypura Chowk, Mubarik Pu', '', 'Sialkot', '', '', 'USD', 'PK', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '80717', 'Chic Creations Ltd.', 'Dobong-Gu', '', 'Karachi', '', '', 'USD', 'PK', '', '', '', 'Postfach 4524', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '80771', 'Dazzling Derma Designs', '', '', 'Bornova-Izmir', '', '', 'USD', 'TR', '', '', '', 'Universite Cad. 374/1', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '80814', 'Style Essence Co. Ltd.', '143-39, Shin II Build.', '', 'Seoul', '', '', 'USD', 'KR', '', '', '', 'Samsung Dong, Kang Nam-Gu', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81049', 'Vogue Visions', 'A-292, Okhla Indl.', '110020', 'Neu-Delhi', '', '', 'USD', 'IN', '', '', '', 'Area Phase - I', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81116', 'Elite Apparel Exchange Ltd.', '228-48 Jayang-Dong', '', 'Seoul', '', '', 'USD', 'KR', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81174', 'Phoenix Couture', 'Civic Center', '00000', 'Lahore', '', '', 'USD', 'PK', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81253', 'Fashion Leather Products', 'Xiguo, Tangnan', '', 'Zhejiang', '', '', 'USD', 'CN', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81267', 'Trendy Threads', 'Baishiqiao Road', '', 'Beijing', '', '', 'USD', 'CN', '', '', '', 'Haidan District', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81275', 'Dashing Textile Co. , Ltd', '', '', '', '', '', 'USD', 'PK', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81288', 'Haute Hassan', 'Postfach P. O. B.', '600001', 'Chennai', '', '', 'USD', 'IN', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81301', 'Elegance GMBH', 'Dar House, Jinnah Street', '51310', 'Sialkot', '', 'Herr Ju Hu ', 'USD', 'PK', '', '', '01A', 'Muradia Road, Model Town', '', 'KC', '1M(8T)', 'FOB', 'AUSLAND', 'EXPORT', 'BEDAV');
        Clear(Vendor);
        InsertData(Vendor, '81307', 'FashionCraft Co., Ltd.', 'Construction Building', '314400', 'Zhejiang', '', '', 'USD', 'CN', '', '', '', '6 Floor, Haining', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81313', 'StyleSculpt Exports', '1467/A, Road No. 13', '110019', 'Neu-Delhi', '', '', 'USD', 'IN', '', '', '', 'Govindpuri', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81319', 'ChicGlam', '', '', 'Seoul', '', '', 'USD', 'KR', '', '', '', 'Yang-Jae 2Dong', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81328', 'MaxTrend Co.', 'Yatap-Dong, Pundang-Ku', '', 'Kyungki-Do', '', '', 'USD', 'KR', '', '', '', 'Seong Nam City', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '70019', 'FashionJet Distribution Concept', 'Hauptstraße', 'CH-75', '0  St.Moritz', '', '', '', 'CH', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'AUSLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, '81335', 'Belle Lady', 'A-165, Preet Vihar', '110092', 'Neu-Delhi', '', '', 'USD', 'IN', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        Clear(Vendor);
        InsertData(Vendor, 'K00110', 'Classy Trends GMBH', 'Xuang Lu 568', '785641', 'Shanghai', '', '', '', 'CN', '', '', '03A', '', '', '', '21 TAGE', 'FOB', 'AUSLAND', 'INLAND', '');
    end;

    /// <summary>
    /// Adds BE-terna Fashion Demo vendor types
    /// </summary>
    /// <param name="Vendor"></param>
    /// <param name="VendorNo"></param>
    /// <param name="FactoryType"></param>
    local procedure AddVendorType(var Vendor: Record Vendor; VendorNo: Code[20]; FactoryType: Enum "BET FN Vendor Type")
    begin
        Vendor.Get(VendorNo);
        Vendor."BET FN Vendor Type" := FactoryType;
        Vendor.Modify(true);
    end;

    /// <summary>
    /// Adds fashion vendor types
    /// </summary>
    local procedure AddVendorTypes()
    var
        Vendor: Record Vendor;
    begin
        Clear(Vendor);
        AddVendorType(Vendor, '70313', Vendor."BET FN Vendor Type"::Factory);
        Clear(Vendor);
        AddVendorType(Vendor, '70310', Vendor."BET FN Vendor Type"::Agency);
        Clear(Vendor);
        AddVendorType(Vendor, '70311', Vendor."BET FN Vendor Type"::Agency);
        Clear(Vendor);
        AddVendorType(Vendor, '70312', Vendor."BET FN Vendor Type"::Agency);
    end;

    /// <summary>
    /// Adds BE-Fashion Demo use vendor colours
    /// </summary>
    /// <param name="Vendor"></param>
    /// <param name="VendorNo"></param>
    local procedure AddUseVendorColours(var Vendor: Record Vendor; VendorNo: Code[20])
    begin
        Vendor.Get(VendorNo);
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify(true);
    end;

    /// <summary>
    /// Adds use vendor colours
    /// </summary>
    local procedure AddUseVendorColours()
    var
        Vendor: Record Vendor;
    begin
        Clear(Vendor);
        AddUseVendorColours(Vendor, '70014');
    end;
}