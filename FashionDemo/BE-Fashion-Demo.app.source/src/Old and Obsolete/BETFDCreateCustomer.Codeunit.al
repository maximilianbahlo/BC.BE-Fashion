#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594447 "BET FD Create Customer"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

    trigger OnRun()
    begin
        CreateStandardData();
        Codeunit.Run(Codeunit::"BET FD Create Agent");
        CreateCustomerGroups();
        CreateFashionData();
        AddCustomerBlockReasonCodes();
    end;

    var
        Customer: Record Customer;
        Counter: Integer;
        PreviousCurrencyCode: Code[10];

    /// <summary>
    /// Inserts Standard CRONUS Data for Customer
    /// </summary>
    /// <param name="No"></param>
    /// <param name="Name"></param>
    /// <param name="Address"></param>
    /// <param name="PostCode"></param>
    /// <param name="City"></param>
    /// <param name="ShipmentMethodCode"></param>
    /// <param name="County"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="CountryRegionCode"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VATRegistrationNo"></param>
    /// <param name="TerritoryCode"></param>
    /// <param name="Address2"></param>
    /// <param name="GLN"></param>
    /// <param name="LanguageCode"></param>
    /// <param name="Contact"></param>
    /// <param name="CustomerPostingGroup"></param>
    /// <param name="GenBusPostingGroup"></param>
    /// <param name="PaymentTermsCode"></param>
    /// <param name="CustomerDiscGroup"></param>
    /// <param name="SalespersonCode"></param>
    local procedure InsertStandardData(No: Code[20]; Name: Text[100]; Address: Text[100];
    PostCode: Code[20]; City: Text[30]; ShipmentMethodCode: Code[10]; County: Text[30];
    CurrencyCode: Code[10]; CountryRegionCode: Code[10];
    LocationCode: Code[10]; VATRegistrationNo: Text[20]; TerritoryCode: Code[10];
    Address2: Text[50]; GLN: Text[13]; LanguageCode: Code[10]; Contact: Text[100];
    CustomerPostingGroup: Code[20]; GenBusPostingGroup: Code[20];
    PaymentTermsCode: Code[10]; CustomerDiscGroup: Code[20]; SalespersonCode: Code[20])
    var
        BETFDDemoDataSetup: Record "BET FD Demo Data Setup";
    begin
        BETFDDemoDataSetup.Get();
        if CurrencyCode = BETFDDemoDataSetup."Currency Code" then
            CurrencyCode := '';

        Customer.Init();
        Customer.Validate("No.", No);
        Customer.Validate(Name, Name);
        Customer.Address := Address;
        if CountryRegionCode = BETFDDemoDataSetup."Country/Region Code" then
            Customer.Validate("Country/Region Code", '')
        else
            Customer.Validate("Country/Region Code", CountryRegionCode);
        Customer."Post Code" := PostCode;
        Customer.City := City;
        Customer.Validate("Currency Code", CurrencyCode);
        Customer.Validate("Shipment Method Code", ShipmentMethodCode);
        Customer."Combine Shipments" := true;
        Customer."Print Statements" := true;
        Customer."Address 2" := Address2;
        Customer.County := County;

        case PreviousCurrencyCode of
            CurrencyCode:
                Counter := Counter + 1;
            else begin
                PreviousCurrencyCode := CurrencyCode;
                Counter := 1;
            end;
        end;

        case (Counter - 1) mod 3 of
            0:
                Customer.Validate("Payment Terms Code", PaymentTermsCode);
            1:
                begin
                    Customer."Customer Disc. Group" := BETFDDemoDataSetup.RetailCode();
                    Customer.Validate("Payment Terms Code", PaymentTermsCode);
                end;
            2:
                begin
                    Customer."Customer Disc. Group" := CustomerDiscGroup;
                    Customer.Validate("Payment Terms Code", PaymentTermsCode);
                end;
        end;

        Customer."Location Code" := LocationCode;
        Customer."VAT Registration No." := VATRegistrationNo;
        Customer.Validate(GLN, GLN);

        if CurrencyCode = '' then
            Customer.Validate("Salesperson Code", SalespersonCode)
        else
            Customer.Validate("Salesperson Code", SalespersonCode);

        Customer."Customer Posting Group" := CustomerPostingGroup;
        Customer.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        Customer."Language Code" := LanguageCode;
        Customer."Territory Code" := TerritoryCode;
        Customer.Insert(true);

        Customer.Validate(Contact, Contact);
        Customer.Modify(true);
    end;

    /// <summary>
    /// Creates CRONUS data
    /// </summary>
    local procedure CreateStandardData()
    begin
        InsertStandardData('10001', 'FashionXpress', 'Bachstraße 123', '', 'Duesseldorf', 'CFR', '', '', 'DE', '', 'DE123456789', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', 'JR');
        InsertStandardData('10200', 'TrendyWays GmbH', 'Karl-Liebknecht-Straße 456', '81243', 'Muenchen', 'CFR', '', '', 'DE', '01', 'DE123456780', '', '', '9012345000004', '', 'Martin Peter', 'INLAND', 'INLAND', '1M(8T)', '', 'JR');
        InsertStandardData('10300', 'ActiveChic KG', 'Georg-Schwarz-Straße 789', '97070', 'Würzburg', 'LIEFERUNG', '', '', 'DE', '', 'DE547562258', '', '', '', '', 'Marion Schäfer', 'INLAND', 'INLAND', '14 TAGE', 'GROSSKUNDE', '');
        InsertStandardData('10400', 'SportSphere GmbH', 'Georg-Schumann-Straße 101', '60313', 'Frankfurt/Main', 'LIEFERUNG', '', '', 'DE', '', 'DE744512345', '', '', '', '', 'Karsten Schneider', 'INLAND', 'INLAND', '21 TAGE', '', '');
        InsertStandardData('11000', 'ActiveWear GmbH', 'August-Bebel-Straße 201', '04228', 'Leipzig', 'LIEFERUNG', '', '', 'DE', '', 'DE974563215', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', 'JR');
        InsertStandardData('11402', 'FashionHub', 'Kurt-Eisner-Straße 301', '', 'Buehl', '', '', '', 'DE', '', 'asdfsadf', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11405', 'UrbanLifestyle', 'Bürgerstraße 85', '', 'Aschersleben', '', '', '', 'DE', '01', 'DE852147963', '', '', '', '', '', 'INLAND', 'INLAND', '7 TAGE', '', '');
        InsertStandardData('11412', 'StyleFiesta', 'Lutherplatz 141', '', 'Roemhild', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11438', 'FashionFusion', 'Mozartweg 24', '', 'Fulda', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11440', 'LeatherCrafts', 'Beethovenstraße 22', '', 'Friedland', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11465', 'StyleSynergy GmbH & Co.', 'Schlossstraße 37', '', 'Stuttgart', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11467', 'UrbanElegance GmbH', 'Bürgerplatz 122', '', 'Luedinghausen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11469', 'Passage Styles', 'Schillerweg 81', '', 'Wissen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11477', 'King Couture', 'Goetheplatz 30', '', 'Muenster', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11484', 'Jean Designs', 'Wettinerstraße 181', '', 'Schweinfurt', '', '', '', 'DE', '', 'DE456798321', '', '', '', '', '', 'INLAND', 'INLAND', '7 TAGE', '', '');
        InsertStandardData('11492', 'MontanaStyle Meid GmbH', 'Goetheplatz 157', '', 'Giessen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11498', 'ProFashion Line', 'Kirchstraße 80', '', 'Untergriesbach', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11501', 'Rackstyle', 'Gartenstraße 3', '', 'Darscheid', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11525', 'RodeoFashion', 'Lindenstraße 1', '', 'Goeppingen', '', '', '', 'DE', '', 'xxx', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11531', 'Polsadoro Styles', 'Bergstraße 78', '', 'Hamm', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11538', 'PowerMode GmbH', 'Friedenstraße 33', '', 'Tuttlingen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11561', 'PropaChic Group', '10,G. Glamour Str., N. Fashion', '', 'Athen', '', '', '', 'GR', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11566', 'Puppel Styles', 'Postfach 1169', '', 'Neu Wulmstorf', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11626', 'DenimDestiny Wiewel', 'Hauptstraße 1', '', 'Oelde', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11629', 'LeatherTrends Shop', 'Marktstraße 6a', '', 'Siegburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11630', 'Paul Chicenkofer', 'Mühlenweg 1501', '', 'Kenzingen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11633', 'Vogue Designs Ltd', 'Plaza Ave 1101', '', 'London W8 6 NA', '', '', '', 'GB', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11634', 'EuroStyle Point', 'Kruindersweg 94', '', 'Maasmechelen', '', '', '', 'BE', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11635', 'DenimHub Trading House', 'B''csi u. 250.', '', 'Budapest', '', '', '', 'HU', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11662', 'Maggie`s', 'Bahnhofstrasse 971', '', 'Krumbach', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11700', 'FurStyle Pelzhaus', 'Hauptstr. 17 a', '', 'Tahlheim', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11705', 'Daniel''s', 'Marktplatz 27', '', 'Hennef', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11707', 'WildWest Shop', 'Marienstr. 14', '', 'Gelsenkirchen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11708', 'CityChic Moden', 'Aeussere-Zwickauer-Str. 41', '', 'Zwickau', '', '', '', 'DE', '', 'DE951753846', '', '', '', '', '', 'INLAND', 'INLAND', '14 TAGE', '', '');
        InsertStandardData('11712', 'American Base', 'Hottingawei 1 a', '', 'Wommels', '', '', '', 'NL', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11718', 'Chic Jeans & Mode', 'Rosenstr. 25', '', 'Paderborn', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11719', 'Winkler Mode', 'Markt 5', '', 'Glauchau', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11720', 'Meyer Roland', 'Muehlenkamp 48', '', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11721', 'Gach Trachtenmoden', 'Kirchenstr. 2', '', 'Brannenburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11729', 'US-Stock Jeans & Camping', 'Im Sommerfeld 18', '', 'Wolfenbuettel', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11735', 'Boehm Streetwear', 'Holstenstr. 63', '', 'Schenefeld/Holstein', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11737', 'Mueller Textilhaus', 'Steinstr. 11', '', 'Rahden', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('12000', 'Trendy Moden', 'Juedenstr. 6', '', 'Goettingen', '', '', '', 'DE', '', 'DE654367135', '', '', '', '', '', 'INLAND', 'INLAND', '21 TAGE', '', '');
        InsertStandardData('12523', 'Sieger Wernbacher KEG       N', 'Veitscherstr. 5', '', 'Mitterdorf', '', '', '', 'AT', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14455', 'FashionLand Vasilios', 'Vogatsikou Str. 8', '', 'Thessaloniki', '', '', '', 'GR', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14471', 'Kuze Lenk SPOL.S.R.O.', 'Presovsko 5', '', 'Pilsen', '', '', '', 'CZ', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14478', 'Esbjerg Skind & Pelz  N/V', 'Torvegade 37', '', 'Esbjerg', '', '', '', 'DK', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14528', 'Junge Mode  Auer', 'Salzburger Platz 21C', '', 'Kaprun', '', '', '', 'AT', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14571', 'VMC Jeans & Sportswear', 'Rindermarkt 8', '', 'Zuerich', '', '', '', 'CH', '', '', '', '', '', '', '', 'AUSLAND', 'EXPORT', '', '', '');
        InsertStandardData('16429', 'Poeschel Moden', 'Schlossstr. 14', '', 'Traun', '', '', '', 'AT', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('16820', 'Huelshoff Leather-Fur-Fashion', 'Nieuwestad 93', '', 'CL Leewarden', '', '', '', 'NL', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('16824', 'SwissStyles', 'Egerlandstr. 1', '', 'Forchheim', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('16825', 'Fashionista Co.', 'Poststraße 123', '', 'Augsburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('20001', 'Chic Trends Ltd.', 'Rosenstraße 54', '49293', 'Bremen', 'EXW', '', '', 'DE', '', 'DE254687456', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '14 TAGE', 'HANDEL', '');
        InsertStandardData('52700', 'StyleHub Dortmund', 'Feldweg 2', '44137', 'Dortmund', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('52701', 'Elite Couture Köln', 'Talstraße  4', '50667', 'Köln', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('52702', 'Charm City Fashion', 'Königstraße 22', '77652', 'Offenburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('52703', 'Elegance Emporium Wiesbaden', 'Waldweg 35', '65183', 'Wiesbaden', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53604', 'Runway Rendezvous Lübeck', 'Ringstraße 54', '23552', 'Lübeck', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53606', 'Augsburg Allure', 'Brückenstraße 6', '86150', 'Augsburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53607', 'Dresden Diva', 'Hintergasse 12', '01069', 'Dresden', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53608', 'Leipzig Luxe', 'Dorfstraße 38', '04109', 'Leipzig', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53609', 'Berlin Boutique', 'Schillerstraße 7', '12163', 'Berlin', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53611', 'Bremen Vogue', 'Mozartweg 5', '28195', 'Bremen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53612', 'Halle Haute', 'Lessingstraße 14', '06108', 'Halle', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53613', 'Berlin Chic', 'Herrmannplatz 1', '10967', 'Berlin', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53614', 'Essen Elegance', 'Schumannstraße 6', '45127', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53615', 'Hamburg Haute', 'Bismarckstraße 4c', '20095', 'Hamburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53617', 'Dortmund Diva', 'Einsteinstraße 30', '44137', 'Dortmund', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53626', 'Nürnberg Nouveau', 'Talstraße 3', '90402', 'Nürnberg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53627', 'Berlin Boutique', 'Herrmanplatz 7', '10967', 'Berlin', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53631', 'Karlsruhe Chic', 'Rosenheimerstrasse 147', '76133', 'Karlsruhe', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53635', 'Hamburg Haute', 'Weselplatz 2', '21073', 'Hamburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53636', 'Hamburg Haven', 'Oldenburgerweg 23', '22041', 'Hamburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53637', 'Essen Elegance 1', 'Ludwigsburgerstrasse 2', '45133', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53639', 'Stuttgart Style', 'Chemnitzerplatz 27', '70173', 'Stuttgart', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53641', 'Trier Trend', 'Rheinlandweg 46', '54290', 'Trier', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53643', 'Göttingen Glam', 'Jülichplatz 43', '37073', 'Göttingen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53645', 'Rosenheim Runway', 'Holsteinring 12', '83022', 'Rosenheim', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53646', 'Gießen Glam', 'Neuköllnerstrasse 64', '35390', 'Gießen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53650', 'Saarbrücken Style', 'Dortmundplatz 15', '66111', 'Saarbrücken', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53658', 'Magdeburg Mode', 'Havelallee 128', '39104', 'Magdeburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53660', 'Bielefeld Boutique', 'Würzburgerstrasse 15', '33602', 'Bielefeld', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53661', 'Essen Elegance', 'Mannheimerweg 147', '45127', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53662', 'Münster Mode', 'Neustrelitzplatz 47', '48143', 'Münster', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('54781', 'Essen Elegance 2', 'Sauerlandring 2', '45133', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', 'Joachim Stenger', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('54782', 'Essen Elegance 3', 'Kielstrasse 3', '45133', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('90000', 'Ethereal Elegance KG', 'Hessenweg 6', '40764', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', 'Postfach 104142', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('90001', 'Ethereal Elegance KG', 'Bonnerplatz 4', '40212', 'Düsseldorf', 'LIEFERUNG', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('90002', 'Ethereal Elegance KG', 'Emslandallee 77', '40764', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90003', 'Ethereal Elegance KG', 'Baden-Württembergstrasse 101', '', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90004', 'Ethereal Elegance KG', 'Lahnplatz 202', '', 'Langen', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90005', 'Ethereal Elegance KG', 'Paderbornerweg 303', '', 'Homburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90006', 'Ethereal Elegance KG', 'Münchnerstrasse 404', '', 'Dornstadt', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93000', 'Ethereal Elegance KG', 'Wuppertalerplatz 505', '40212', 'Düsseldorf', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93001', 'Ethereal Elegance KG', 'Flensburgerring 66', '41061', 'Mönchengladbach', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93002', 'Ethereal Elegance KG', 'Magdeburgerstrasse 78', '41460', 'Neuss', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93005', 'Ethereal Elegance KG', 'Oberstdorfallee 3', '45127', 'Essen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93006', 'Ethereal Elegance KG', 'Lüneburgerweg 15', '45657', 'Recklinghausen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93007', 'Ethereal Elegance KG', 'Mecklenburgerplatz 22', '42103', 'Wuppertal', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93008', 'Ethereal Elegance KG', 'Saalestrasse 4', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93009', 'Ethereal Elegance KG', 'Erfurtallee 1', '58585', 'Hagen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93010', 'Ethereal Elegance KG', 'Chemnitzerstrasse 7', '43383', 'Dortmund', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93011', 'Ethereal Elegance KG', 'Bremerplatz 44', '44532', 'Lünen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93012', 'Ethereal Elegance KG', 'Wiesbadenerstrasse 12', '59423', 'Unna', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93013', 'Ethereal Elegance KG', 'Karlsruherweg 77', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93014', 'Ethereal Elegance KG', 'Stuttgarterplatz 88', '45472', 'Mühlheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93015', 'Ethereal Elegance KG', 'Göttingenallee 909', '46395', 'Bocholt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93016', 'Ethereal Elegance KG', 'Heilbronnerstrasse 11', '46047', 'Oberhausen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93017', 'Ethereal Elegance KG', 'Odenwaldweg 19', '60388', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93018', 'Ethereal Elegance KG', 'Jenaerplatz 20', '63263', 'Neu Isenburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93019', 'Ethereal Elegance KG', 'Neuschwansteinring 23', '65843', 'Sulzbach/Taunus', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93020', 'Ethereal Elegance KG', 'Jenaerplatz 31', '35390', 'Gießen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93021', 'Ethereal Elegance KG', 'Neuschwansteinring 7', '55116', 'Mainz', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93022', 'Ethereal Elegance KG', 'Kasselstrasse 27', '65185', 'Wiesbaden', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93023', 'Ethereal Elegance KG', 'Rostockerplatz 58', '63739', 'Aschaffenburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93024', 'Ethereal Elegance KG', 'Trierweg 78', '68519', 'Viernheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93025', 'Ethereal Elegance KG', 'Bonnerstrasse 46', '67061', 'Ludwigshafen', '', '', '', 'DE', '', 'DE121287018', '', 'Rhein Galerie', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93026', 'Ethereal Elegance KG', 'Fuldastrasse 11', '12163', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93027', 'Ethereal Elegance KG', 'Schwerinerweg 50', '10789', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93028', 'Ethereal Elegance KG', 'Fuldastrasse 49', '15745', 'Wildau', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93029', 'Ethereal Elegance KG', 'Oberhausenplatz 74', '04109', 'Leipzig', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93030', 'Ethereal Elegance KG', 'Goethestrasse 66', '06844', 'Dessau', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93031', 'Ethereal Elegance KG', 'Schillerplatz 84', '60313', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93032', 'Ethereal Elegance KG', 'Mozartweg 56', '68161', 'Mannheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93033', 'Ethereal Elegance KG', 'Beethovenallee 95', '76133', 'Karlsruhe', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93034', 'Ethereal Elegance KG', 'Brandenburgerstrasse 12', '66111', 'Saarbrücken', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93035', 'Ethereal Elegance KG', 'Gutenbergplatz 22', '66740', 'Saarlouis', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93036', 'Ethereal Elegance KG', 'Bismarckallee 67', '66424', 'Homburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93037', 'Ethereal Elegance KG', 'Einsteinweg 4', '89073', 'Ulm', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93038', 'Ethereal Elegance KG', 'Humboldtstrasse 123', '86150', 'Augsburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93039', 'Ethereal Elegance KG', 'Wagnerplatz 456', '83022', 'Rosenheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93040', 'Ethereal Elegance KG', 'Friedrichstrasse 789', '91052', 'Erlangen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93041', 'Ethereal Elegance KG', 'Heidelbergweg 321', '06254', 'Günthersdorf', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93042', 'Ethereal Elegance KG', 'Friedrichstrasse 555', '13364', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93044', 'Ethereal Elegance KG', 'Schlossallee 987', '51373', 'Leverkusen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93045', 'Ethereal Elegance KG', 'Goebbelsplatz 246', '52249', 'Eschweiler', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93046', 'Ethereal Elegance KG', 'Hansestrasse 789', '50354', 'Hürth', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93047', 'Ethereal Elegance KG', 'Rhinestrasse 101', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93048', 'Ethereal Elegance KG', 'Bayernring 555', '42651', 'Solingen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93049', 'Ethereal Elegance KG', 'Schwarzwaldweg 789', '40721', 'Hilden', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93050', 'Ethereal Elegance KG', 'Berlinerplatz 333', '10627', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93051', 'Ethereal Elegance KG', 'Gutenbergstrasse 567', '67655', 'Kaiserslautern', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93052', 'Ethereal Elegance KG', 'Kurfürstendamm 111', '94242', 'Regensburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93053', 'Ethereal Elegance KG', 'Karl-Marx-Allee 789', '51465', 'Bergisch-Gladbach', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93054', 'Ethereal Elegance KG', 'Brechtgasse 555', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93055', 'Ethereal Elegance KG', 'Römerstrasse 123', '53840', 'Troisdorf', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93056', 'Ethereal Elegance KG', 'Schlossplatz 789', '63450', 'Hanau', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93057', 'Ethereal Elegance KG', 'Rathausallee 555', '60439', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93058', 'Ethereal Elegance KG', 'Thüringenweg 789', '63205', 'Langen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93059', 'Ethereal Elegance KG', 'Mainzerstrasse 789', '59065', 'Hamm', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93060', 'Ethereal Elegance KG', 'Elbepromenade 246', '14480', 'Potsdam', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93061', 'Ethereal Elegance KG', 'Reichenbachstrasse 789', '80997', 'München', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93064', 'Ethereal Elegance KG', 'Schleswig-Holsteinring 55', '13364', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93079', 'Ethereal Elegance KG', 'Bodenseepromenade 5', '12679', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('93080', 'Ethereal Elegance KG', 'Lindenallee 456', '56068', 'Koblenz', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93081', 'Ethereal Elegance KG', 'Dresdenerstrasse 90', '57072', 'Siegen', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93082', 'Ethereal Elegance KG', 'Nürnbergerplatz 341', '64331', 'Weiterstadt', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93083', 'Ethereal Elegance KG', 'Weimarweg 56', '52349', 'Düren', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93084', 'Ethereal Elegance KG', 'Königsallee 9', '60327', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93085', 'Ethereal Elegance KG', 'Weserstrasse 5', '70173', 'Stuttgart', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93156', 'Ethereal Elegance KG', 'Rhinelandplatz 124', '50667', 'Köln', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93792', 'Ethereal Elegance KG', 'Saarbrückenweg 123', '12351', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93793', 'Ethereal Elegance KG', 'Mannheimerstrasse 56', '66538', 'Neunkirchen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93794', 'Ethereal Elegance KG', 'Lübeckerring 6', '61348', 'Bad Homburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93795', 'Ethereal Elegance KG', 'Frankfurterplatz 4', '13364', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93796', 'Ethereal Elegance KG', 'Potsdamerstrasse 1', '10117', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93797', 'Ethereal Elegance KG', 'Schwarzwaldallee 763', '06108', 'Halle/Saale', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93798', 'Ethereal Elegance KG', 'Koblenzerweg 71', '13581', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93800', 'Ethereal Elegance KG', 'Teutoburgerstrasse 5', '2723 RT', 'Zoetermeer', '', '', '', 'NL', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('94000', 'Ethereal Elegance KG (Nord)', 'Magdeburgerplatz 116', '20095', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94001', 'Ethereal Elegance KG', 'Hanauweg 16', '22609', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94002', 'Ethereal Elegance KG', 'Rügenstrasse 99', '21465', 'Reinbek', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94050', 'Ethereal Elegance KG', 'Augsburgallee 8', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94100', 'Ethereal Elegance KG', 'Elsassring 8', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94101', 'Ethereal Elegance KG', 'Harzring 7', '23552', 'Lübeck', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94102', 'Ethereal Elegance KG', 'Speyerplatz 4b', '01069', 'Dresden', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94103', 'Ethereal Elegance KG', 'Mönckeberg Str. 123', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94104', 'Ethereal Elegance KG', 'Kirchstraße  456', '21335', 'Lüneburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94105', 'Ethereal Elegance KG', 'Mönckeberg Street 1', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94106', 'Ethereal Elegance KG', 'Osdorfer Lane 2', '22609', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94107', 'Ethereal Elegance KG', 'Sophienblatt 3', '24103', 'Kiel', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94108', 'Ethereal Elegance KG', 'Bahnhof Lane 4', '33602', 'Bielefeld', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94109', 'Ethereal Elegance KG', 'Ossenreyerstr. 5', '18439', 'Stralsund', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94110', 'Ethereal Elegance KG', 'Heegbarg 17', '22391', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94112', 'Ethereal Elegance KG', 'Berliner Allee 5a', '22850', 'Norderstedt', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94113', 'Ethereal Elegance KG', 'Holm 76', '24937', 'Flensburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94114', 'Ethereal Elegance KG', 'Kupferhof 90', '21029', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94115', 'Ethereal Elegance KG', 'Ludgeristr. 56', '48143', 'Münster', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94116', 'Ethereal Elegance KG', 'Neumarkt 113', '09111', 'Chemnitz', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94117', 'Ethereal Elegance KG', 'Karmarschstr. 5', '30159', 'Hannover', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94118', 'Ethereal Elegance KG', 'Kröpeliner Str. 7', '18055', 'Rostock', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94119', 'Ethereal Elegance KG', 'Hans-Bredow-Str. 8', '29292', 'Bremen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94120', 'Ethereal Elegance KG', 'Obernstr.', '29292 9', 'Bremen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94121', 'Ethereal Elegance KG', 'Alter Dorfweg 44', '29292', 'Bremen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94122', 'Ethereal Elegance KG', 'Nikolaiort 56', '49074', 'Osnabrück', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94123', 'Ethereal Elegance KG', 'Schuhstr. 77', '38100', 'Braunschweig', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94124', 'Ethereal Elegance KG', 'Westernstr. 120', '33098', 'Paderborn', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94125', 'Ethereal Elegance KG', 'Königsplatz 789', '34117', 'Kassel', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('D00070', 'BEDAV', 'Bornaer Straße 20', '04288', 'Liebertwolkwitz', '', '', '', 'DE', '', '', '', '', '', 'DEU', '', '', '', '', '', '');
        InsertStandardData('D00120', 'Alpine Couture GmbH', 'Mozartplatz 123', '9900', 'Nussdorf', '', '', '', 'AT', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('D00130', 'Vivid Sportswear', 'Humboldtplatz 456', '5441', 'Abtenau', '', '', '', 'AT', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('D00140', 'Fashion Footwear Zaisenberger', 'Robert-Koch-Straße 678', '8984', 'Kainisch', '', '', '', 'AT', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('D00160', 'Helmut Müller', 'Bismarckstraße 17', '04299', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'EXPORT', '1M(8T)', '', '');
        InsertStandardData('D00180', 'Müller''s Style Hub GmbH', 'Chemnitzerstr. 456', '04289', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00190', 'Trendy Modehaus Müller', 'Modehausstrasse 101', '04288', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00200', 'Fischer''s Fashion House', 'Fischerring 5', '04299', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00220', 'Max Mustermann', 'Gartenweg 11', '012345', 'Musterort', 'LIEFERUNG', '', '', 'DE', '', '', '', '', '', 'ENU', '', 'INLAND', 'INLAND', '14 TAGE', '', '');
        InsertStandardData('D00230', 'Fashionista Peter Lustig', 'Nonnenstraße 34', '04229', 'Leipzig', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '14 TAGE', '', '');
        InsertStandardData('D00310', 'Velvet Vogue Creations GmbH', 'Paulstraße 123,', '15363', ' Dahlwitz-Hoppegarten', 'EXW', '', '', 'DE', '', 'DE813877006', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('DEBI', 'Sapphire Silhouettes Couture', 'Humboldtstraße 63', '', 'Wiesbaden', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('IC1020', 'Luxe Threads Emporium Sales', 'Strøget 101b', 'DK-2100', 'København Ø', '', '', 'DKK', 'DK', '', '34192020', '', '', '', 'DAN', '', 'AUSLAND', 'EU', '1M(8T)', '', '');
        InsertStandardData('IC1030', 'SilkSymphony Designs', 'Finkenweg 321', 'DE-20097', 'Hamburg', '', '', '', 'DE', '', '111111111', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
    end;

    /// <summary>
    /// Sets Is Head Establishment and Organization Unit to true for some customers
    /// </summary>
    local procedure IsHeadEstablishmentAndOrganizationUnit()
    begin
        Customer.Get(10200);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(53637);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(54781);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(54782);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90000);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90001);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90002);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90003);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90004);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90005);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(90006);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(94000);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);

        Customer.Get(94001);
        Customer.Validate("BET FN Is Head Establishment", true);
        Customer.Validate("BET FN Is Organization Unit", true);
        Customer.Modify(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo customer groups
    /// </summary>
    /// <param name="BETFNCustomerGroup"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    local procedure CreateCustomerGroup(var BETFNCustomerGroup: Record "BET FN Customer Group"; Code: Code[10]; Description: Text[50])
    begin
        BETFNCustomerGroup.Init();
        BETFNCustomerGroup.Code := Code;
        BETFNCustomerGroup.Description := Description;
        BETFNCustomerGroup.Insert(true);
    end;

    /// <summary>
    /// Creates fashion customer groups
    /// </summary>
    local procedure CreateCustomerGroups()
    var
        BETFNCustomerGroup: Record "BET FN Customer Group";
    begin
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '004', '');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '01', 'Sports major customers');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '02', 'Franchise Stores');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '03', 'Multilabel');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '04', 'Shop in Shop System');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '05', 'Boutiques');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '06', 'Marketplace');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '07', 'Buyer remaining goods');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '08', 'Outlet');
    end;

    /// <summary>
    /// Inserts Fashion data for Customer
    /// </summary>
    /// <param name="No"></param>
    /// <param name="OrganizationUnitNo"></param>
    /// <param name="CustomerStrucSortg"></param>
    /// <param name="TypeOfSendCrMemo"></param>
    /// <param name="TypeOfSendInvoice"></param>
    /// <param name="AgentNo"></param>
    /// <param name="CustomerType"></param>
    /// <param name="HeadEstablishmentNo"></param>
    /// <param name="BranchNo"></param>
    /// <param name="CustomerGroup"></param>
    /// <param name="EDIPartnerCode"></param>
    /// <param name="CustomerBlockRsnCode"></param>
    /// <param name="IsCustomer"></param>
    local procedure InsertFashionData(No: Code[20]; OrganizationUnitNo: Code[20]; CustomerStrucSortg: Integer;
    TypeOfSendCrMemo: Code[10]; TypeOfSendInvoice: Code[10]; AgentNo: Code[20];
    CustomerType: Enum "BET FN Customer Type"; HeadEstablishmentNo: Code[20]; BranchNo: Code[10];
    CustomerGroup: Code[20]; EDIPartnerCode: Code[10]; CustomerBlockRsnCode: Code[10]; IsCustomer: Boolean)
    begin
        Customer.Get(No);

        if HeadEstablishmentNo <> '' then
            Customer.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
        Customer.Validate("BET FN Organization Unit No", OrganizationUnitNo);
        if IsCustomer then
            Customer.Validate("BET FN Is Customer", IsCustomer);
        Customer."BET FN Customer Struc Sortg" := CustomerStrucSortg;
        Customer.Validate("BET FN Type Of Send Cr Memo", TypeOfSendCrMemo);
        Customer.Validate("BET FN Type Of Send Invoice", TypeOfSendInvoice);
        Customer."BET FN Agent No" := AgentNo;
        Customer."BET FN Customer Type" := CustomerType;
        Customer."BET FN Branch No" := BranchNo;
        Customer."BET FN Customer Group" := CustomerGroup;
        Customer."BET FN EDI Partner Code" := EDIPartnerCode;
        Customer."BET FN Customer Block Rsn Code" := CustomerBlockRsnCode;

        Customer.Modify(true);
    end;

    /// <summary>
    /// Creates Fashion data
    /// </summary>
    local procedure CreateFashionData()
    begin
        IsHeadEstablishmentAndOrganizationUnit();
        InsertFashionData('10200', '10200', 10, '11', '01', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '10200', '', '01', '001', '', true);
        InsertFashionData('52700', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '232', '004', 'BETERNA', '', true);
        InsertFashionData('52701', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '162', '004', 'BETERNA', '', true);
        InsertFashionData('52702', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '317', '004', 'BETERNA', '', true);
        InsertFashionData('52703', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '196', '004', 'BETERNA', '', true);
        InsertFashionData('53604', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '165', '02', 'BETERNA', '', true);
        InsertFashionData('53606', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '247', '004', 'BETERNA', '', true);
        InsertFashionData('53607', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '271', '07', 'BETERNA', '', true);
        InsertFashionData('53608', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '300', '01', 'BETERNA', '', true);
        InsertFashionData('53609', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '112', '01', 'BETERNA', '', true);
        InsertFashionData('53611', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '107', '02', 'BETERNA', '', true);
        InsertFashionData('53612', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '253', '01', 'BETERNA', '', true);
        InsertFashionData('53613', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '101', '01', 'BETERNA', '', true);
        InsertFashionData('53614', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '129', '02', 'BETERNA', '', true);
        InsertFashionData('53615', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '149', '02', 'BETERNA', '', true);
        InsertFashionData('53617', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '119', '02', 'BETERNA', '', true);
        InsertFashionData('53626', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '176', '004', 'BETERNA', '', true);
        InsertFashionData('53627', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '101', '01', 'BETERNA', '', true);
        InsertFashionData('53631', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '158', '01', 'BETERNA', '', true);
        InsertFashionData('53635', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '148', '02', 'BETERNA', '', true);
        InsertFashionData('53636', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '150', '02', 'BETERNA', '', true);
        InsertFashionData('53639', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '320', '02', 'BETERNA', '', true);
        InsertFashionData('53641', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '261', '02', 'BETERNA', '', true);
        InsertFashionData('53643', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '141', '02', 'BETERNA', '', true);
        InsertFashionData('53645', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '184', '07', 'BETERNA', '', true);
        InsertFashionData('53646', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '139', '004', 'BETERNA', '', true);
        InsertFashionData('53650', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '186', '02', 'BETERNA', '', true);
        InsertFashionData('53658', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '301', '01', 'BETERNA', '', true);
        InsertFashionData('53660', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '103', '004', 'BETERNA', '', true);
        InsertFashionData('53661', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '129', '004', 'BETERNA', '', true);
        InsertFashionData('53662', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '174', '004', 'BETERNA', '', true);
        InsertFashionData('90001', '90001', 10, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '03', 'EPIC', '', true);
        InsertFashionData('93000', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '003', '', '', '', true);
        InsertFashionData('93001', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '071', '', '', '', true);
        InsertFashionData('93002', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '122', '', '', '', true);
        InsertFashionData('93005', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '005', '', '', '', true);
        InsertFashionData('93006', '90002', 90, '', '03', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '012', '', '', '', true);
        InsertFashionData('93007', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '018', '', '', '', true);
        InsertFashionData('93009', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '185', '', '', '', true);
        InsertFashionData('93010', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '040', '', '', '', true);
        InsertFashionData('93011', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '052', '', '', '', true);
        InsertFashionData('93012', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '069', '', '', '', true);
        InsertFashionData('93014', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '028', '', '', '', true);
        InsertFashionData('93015', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '044', '', '', '', true);
        InsertFashionData('93016', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '065', '', '', '', true);
        InsertFashionData('93017', '90004', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '022', '', '', '', true);
        InsertFashionData('93018', '90004', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '024', '', '', '', true);
        InsertFashionData('93019', '90005', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '049', '', '', '', true);
        InsertFashionData('93020', '90004', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '027', '', '', '', true);
        InsertFashionData('93021', '90004', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '035', '', '', '', true);
        InsertFashionData('93022', '90005', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '062', '', '', '', true);
        InsertFashionData('93023', '90005', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '109', '', '', '', true);
        InsertFashionData('93024', '90006', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '037', '', '', '', true);
        InsertFashionData('93025', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '050', '', '', '', true);
        InsertFashionData('93026', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '009', '', '', '', true);
        InsertFashionData('93027', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '010', '', '', '', true);
        InsertFashionData('93028', '90003', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '201', '', '', '', true);
        InsertFashionData('93029', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '046', '', '', '', true);
        InsertFashionData('93030', '90003', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '148', '', '', '', true);
        InsertFashionData('93031', '90004', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '007', '', '', '', true);
        InsertFashionData('93032', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '020', '', '', '', true);
        InsertFashionData('93033', '90006', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '026', '', '', '', true);
        InsertFashionData('93034', '90005', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '054', '', '', '', true);
        InsertFashionData('93035', '90005', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '060', '', '', '', true);
        InsertFashionData('93036', '90005', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '061', '', '', '', true);
        InsertFashionData('93037', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '056', '', '', '', true);
        InsertFashionData('93038', '90006', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '057', '', '', '', true);
        InsertFashionData('93039', '90006', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '053', '', '', '', true);
        InsertFashionData('93040', '90006', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '073', '', '', '', true);
        InsertFashionData('93041', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '047', '', '', '', true);
        InsertFashionData('93044', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '101', '', '', '', true);
        InsertFashionData('93045', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '139', '', '', '', true);
        InsertFashionData('93046', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '141', '', '', '', true);
        InsertFashionData('93048', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '058', '', '', '', true);
        InsertFashionData('93049', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '072', '', '', '', true);
        InsertFashionData('93050', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '208', '', '', '', true);
        InsertFashionData('93051', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '213', '', '', '', true);
        InsertFashionData('93052', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '214', '', '', '', true);
        InsertFashionData('93053', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '202', '', '', '', true);
        InsertFashionData('93055', '90002', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '207', '', '', '', true);
        InsertFashionData('93056', '90004', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '104', '', '', '', true);
        InsertFashionData('93057', '90004', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '210', '', '', '', true);
        InsertFashionData('93059', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '206', '', '', '', true);
        InsertFashionData('93060', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '224', '', '', '', true);
        InsertFashionData('93061', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '225', '', '', '', true);
        InsertFashionData('93079', '90003', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '233', '', '', '', true);
        InsertFashionData('93080', '90004', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '235', '', '', '', true);
        InsertFashionData('93081', '90002', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '236', '', '', '', true);
        InsertFashionData('93082', '90005', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '239', '', '', '', true);
        InsertFashionData('93083', '90002', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '242', '', '', '', true);
        InsertFashionData('93084', '90004', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '248', '', '', '', true);
        InsertFashionData('93085', '90006', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '227', '', '', '', true);
        InsertFashionData('93156', '90002', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '226', '', '', '', true);
        InsertFashionData('93792', '90003', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '211', '', '', '', true);
        InsertFashionData('93793', '90005', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '223', '', '', '', true);
        InsertFashionData('93794', '90004', 90, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '209', '', '', '', true);
        InsertFashionData('93796', '90003', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '266', '', '', '', true);
        InsertFashionData('93797', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '229', '', '', '', true);
        InsertFashionData('93798', '90003', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '230', '', '', '', true);
        InsertFashionData('94050', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '401', '', '', '', true);
        InsertFashionData('94100', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '601', '', '', '', true);
        InsertFashionData('94101', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '611', '', '', '', true);
        InsertFashionData('94102', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '621', '', '', '', true);
        InsertFashionData('94103', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '631', '', '', '', true);
        InsertFashionData('94104', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '641', '', '', '', true);
        InsertFashionData('94106', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '691', '', '', '', true);
        InsertFashionData('94107', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '721', '', '', '', true);
        InsertFashionData('94108', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '731', '', '', '', true);
        InsertFashionData('94109', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '761', '', '', '', true);
        InsertFashionData('94110', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '781', '', '', '', true);
        InsertFashionData('94112', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '811', '', '', '', true);
        InsertFashionData('94113', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '821', '', '', '', true);
        InsertFashionData('94114', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '831', '', '', '', true);
        InsertFashionData('94115', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '841', '', '', '', true);
        InsertFashionData('94116', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '851', '', '', '', true);
        InsertFashionData('94117', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '861', '', '', '', true);
        InsertFashionData('94118', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '871', '', '', '', true);
        InsertFashionData('94119', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '891', '', '', '', true);
        InsertFashionData('94120', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '901', '', '', '', true);
        InsertFashionData('94121', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '931', '', '', '', true);
        InsertFashionData('94122', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '941', '', '', '', true);
        InsertFashionData('94123', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '951', '', '', '', true);
        InsertFashionData('94124', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '961', '', '', '', true);
        InsertFashionData('94125', '94001', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '971', '', '', '', true);
        InsertFashionData('10001', '', 90, '11', '04', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '02', 'BEDAV', '', false);
        InsertFashionData('10300', '', 0, '11', '01', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('10400', '', 0, '11', '04', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11000', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', 'BEDAV', '', false);
        InsertFashionData('11402', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11405', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11412', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('11438', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11440', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11465', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11467', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11469', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11477', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11484', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11492', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11498', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11501', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11525', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11531', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11538', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('11561', '', 0, '', '', '002', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11566', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11626', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11629', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11630', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11633', '', 0, '', '', '999', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11634', '', 0, '', '', '999', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11635', '', 0, '', '', '999', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11662', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11700', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11705', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11707', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11708', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11712', '', 0, '', '', '004', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11718', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11719', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11720', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('11721', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11729', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11735', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('11737', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('12000', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('12523', '', 0, '', '', '001', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('14455', '', 0, '', '', '002', Customer."BET FN Customer Type"::Agent, '', '', '', '', '', false);
        InsertFashionData('14471', '', 0, '', '', '999', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('14478', '', 0, '', '', '003', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('14528', '', 0, '', '', '001', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('14571', '', 0, '', '', '999', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('16429', '', 0, '', '', '001', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('16820', '', 0, '', '', '004', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('16824', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('16825', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('20001', '', 0, '11', '01', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('53637', '53637', 20, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '', '', '004', 'BETERNA', '', false);
        InsertFashionData('54781', '54781', 20, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '', '004', 'BETERNA', '', false);
        InsertFashionData('54782', '', 10, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '', '', '004', 'BETERNA', '', false);
        InsertFashionData('90000', '', 90, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90000', '', '', '', '', false);
        InsertFashionData('90002', '', 20, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '', '', '', false);
        InsertFashionData('90003', '', 20, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '', '', '', false);
        InsertFashionData('90004', '', 20, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '', '', '', false);
        InsertFashionData('90005', '', 20, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '', '', '', false);
        InsertFashionData('90006', '', 20, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '', '', '', false);
        InsertFashionData('93008', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '100', '', '', '', false);
        InsertFashionData('93013', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '041', '', '', '', false);
        InsertFashionData('93042', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '134', '', '', '', false);
        InsertFashionData('93047', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '114', '', '', '', false);
        InsertFashionData('93054', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '203', '', '', '', false);
        InsertFashionData('93058', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '212', '', '', '', false);
        InsertFashionData('93064', '', 0, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '228', '', '', '', false);
        InsertFashionData('93795', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '222', '', '', '', false);
        InsertFashionData('93800', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '', '', '', false);
        InsertFashionData('94000', '', 10, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('94001', '', 20, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '', '', '', '', false);
        InsertFashionData('94002', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '', '', '', '', false);
        InsertFashionData('94105', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '651', '', '', '', false);
        InsertFashionData('D00070', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00160', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00180', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00190', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00200', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00220', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('D00230', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00310', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('DEBI', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('IC1020', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('IC1030', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
    end;

    /// <summary>
    /// Adds customer block reason code
    /// </summary>
    /// <param name="No"></param>
    /// <param name="CustomerBlockRsnCode"></param>
    local procedure AddCustomerBlockReasonCode(No: Code[20]; CustomerBlockRsnCode: Code[10])
    begin
        Customer.Get(No);
        Customer."BET FN Customer Block Rsn Code" := CustomerBlockRsnCode;
        Customer.Modify(true);
    end;

    /// <summary>
    /// Adds fashion customer block reason code
    /// </summary>
    local procedure AddCustomerBlockReasonCodes()
    begin
        AddCustomerBlockReasonCode('11412', '000');
        AddCustomerBlockReasonCode('11538', '000');
        AddCustomerBlockReasonCode('11720', '000');
        AddCustomerBlockReasonCode('12523', '000');
        AddCustomerBlockReasonCode('14478', '000');
        AddCustomerBlockReasonCode('14528', '000');
        AddCustomerBlockReasonCode('D00220', '000');
        AddCustomerBlockReasonCode('D00310', '000');
    end;


}

