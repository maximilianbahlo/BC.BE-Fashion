codeunit 50509 "BET FN Create Customer"
{

    trigger OnRun()
    begin
        CreateStandardData();
        Codeunit.Run(Codeunit::"BET FN Create Agent");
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
    PostCode: Text[30]; City: Text[30]; ShipmentMethodCode: Code[10]; County: Text[30];
    CurrencyCode: Code[10]; CountryRegionCode: Code[10];
    LocationCode: Code[10]; VATRegistrationNo: Text[20]; TerritoryCode: Code[10];
    Address2: Text[50]; GLN: Text[13]; LanguageCode: Code[10]; Contact: Text[100];
    CustomerPostingGroup: Code[20]; GenBusPostingGroup: Code[20];
    PaymentTermsCode: Code[10]; CustomerDiscGroup: Code[20]; SalespersonCode: Code[20])
    var
        DemoDataSetup: Record "BET FN Demo Data Setup";
    begin
        DemoDataSetup.Get();
        if CurrencyCode = DemoDataSetup."Currency Code" then
            CurrencyCode := '';

        Customer.Init();
        Customer.Validate("No.", No);
        Customer.Validate(Name, Name);
        Customer.Address := Address;
        if CountryRegionCode = DemoDataSetup."Country/Region Code" then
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
                    Customer."Customer Disc. Group" := DemoDataSetup.RetailCode();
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
        InsertStandardData('10000', 'MÜLLER KG', 'Tischlerstr. 4-10', '', 'Duesseldorf', 'CFR', '', '', 'DE', '', 'DE123456789', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', 'JR');
        InsertStandardData('10200', 'Sports & Fun GmbH', 'Ludwig-Erhardt-Platz 12', '81243', 'Muenchen', 'CFR', '', '', 'DE', '01', 'DE123456780', '', '', '9012345000004', '', 'Martin Peter', 'INLAND', 'INLAND', '1M(8T)', '', 'JR');
        InsertStandardData('10300', 'Triathlon KG', 'Robert-Koch-Str. 21', '97070', 'Würzburg', 'LIEFERUNG', '', '', 'DE', '', 'DE547562258', '', '', '', '', 'Marion Schäfer', 'INLAND', 'INLAND', '14 TAGE', 'GROSSKUNDE', '');
        InsertStandardData('10400', 'World of Sport GmbH', 'Blumenstraße 13', '60313', 'Frankfurt/Main', 'LIEFERUNG', '', '', 'DE', '', 'DE744512345', '', '', '', '', 'Karsten Schneider', 'INLAND', 'INLAND', '21 TAGE', '', '');
        InsertStandardData('11000', 'BEDAV GmbH', 'Bornaer Str.19', '04228', 'Leipzig', 'LIEFERUNG', '', '', 'DE', '', 'DE974563215', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', 'JR');
        InsertStandardData('11402', 'Pfeiffer Modehaus', 'Eisenbahnstrasse 22', '', 'Buehl', '', '', '', 'DE', '', 'asdfsadf', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11405', 'U.S.-Shop Freizeit & Sportsw.', 'Vor dem Steintor 2', '', 'Aschersleben', '', '', '', 'DE', '01', 'DE852147963', '', '', '', '', '', 'INLAND', 'INLAND', '7 TAGE', '', '');
        InsertStandardData('11412', 'Enna-Moden', 'Heurichstrasse 5', '', 'Roemhild', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11438', 'Hohmann & Heil Textil-', 'Kuenzeller Strasse 29', '', 'Fulda', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11440', 'Leder & Textilhof', 'Rudolf-Breitscheid-Str. 100', '', 'Friedland', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11465', 'Josef Nuspl GmbH & Co.', 'Unterlaender Strasse 29 - 31', '', 'Stuttgart', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11467', 'Hasard GmbH', 'Muensterstrasse 14', '', 'Luedinghausen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11469', 'Passage Kaufhaus Becher', 'Mittelstrasse 1 - 11', '', 'Wissen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11477', 'King Kong', 'Juedefelderstrasse 47', '', 'Muenster', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11484', 'Jean Drescher', 'Kesslergasse 8 - 12', '', 'Schweinfurt', '', '', '', 'DE', '', 'DE456798321', '', '', '', '', '', 'INLAND', 'INLAND', '7 TAGE', '', '');
        InsertStandardData('11492', 'Montanara Meid GmbH', 'Marktstrasse 3', '', 'Giessen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11498', 'Proell Bekleidung', 'Langer Strasse 9', '', 'Untergriesbach', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11501', 'Rackdress', 'Hoerscheider Strasse 5', '', 'Darscheid', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11525', 'Rodeo', 'Freihofstrasse 18', '', 'Goeppingen', '', '', '', 'DE', '', 'xxx', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11531', 'Polsadoro Germany', 'Schillerplatz 1 - 2', '', 'Hamm', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11538', 'Power Fashion', 'Stuttgarter Strasse 8', '', 'Tuttlingen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11561', 'Propaganda Nicolas Group', '10,G. Bacou Str., N. Filothe', '', 'Athen', '', '', '', 'GR', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11566', 'Puppel Bekleidungshaus', 'Postfach 1169', '', 'Neu Wulmstorf', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11626', 'Jeans-Center Wiewel', 'Stromberger Tor 17', '', 'Oelde', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11629', 'Leder Shop', 'Brauhofgalerie 3', '', 'Siegburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11630', 'Paul Dillenkofer', 'Huernheimweg 6', '', 'Kenzingen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11633', 'Designer Costumes Ltd', '275 Kensington High Street', '', 'London W8 6 NA', '', '', '', 'GB', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11634', 'N. V. Fashion Point', 'Kruindersweg 94', '', 'Maasmechelen', '', '', '', 'BE', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11635', 'Boerze The Jeans Trading Hous', 'B''csi u. 250.', '', 'Budapest', '', '', '', 'HU', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11662', 'Maggie`s', 'Bahnhofstrasse 9', '', 'Krumbach', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11700', 'Hempel Pelzhaus', 'Hauptstr. 17 a', '', 'Tahlheim', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11705', 'Daniel''s', 'Marktplatz 27', '', 'Hennef', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11707', 'Country- & Western-Shop', 'Marienstr. 14', '', 'Gelsenkirchen', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11708', 'City-Moden', 'Aeussere-Zwickauer-Str. 41', '', 'Zwickau', '', '', '', 'DE', '', 'DE951753846', '', '', '', '', '', 'INLAND', 'INLAND', '14 TAGE', '', '');
        InsertStandardData('11712', 'American Base', 'Hottingawei 1 a', '', 'Wommels', '', '', '', 'NL', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('11718', 'Jeans & Mode', 'Rosenstr. 25', '', 'Paderborn', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11719', 'Winkler Mode', 'Markt 5', '', 'Glauchau', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11720', 'Meyer Roland', 'Muehlenkamp 48', '', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11721', 'Gach Trachtenmoden', 'Kirchenstr. 2', '', 'Brannenburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11729', 'US-Stock Jeans & Camping', 'Im Sommerfeld 18', '', 'Wolfenbuettel', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11735', 'Boehm Streetwear', 'Holstenstr. 63', '', 'Schenefeld/Holstein', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('11737', 'Mueller Textilhaus', 'Steinstr. 11', '', 'Rahden', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('12000', 'Blum Moden', 'Juedenstr. 6', '', 'Goettingen', '', '', '', 'DE', '', 'DE654367135', '', '', '', '', '', 'INLAND', 'INLAND', '21 TAGE', '', '');
        InsertStandardData('12523', 'Sieger Wernbacher KEG       N', 'Veitscherstr. 5', '', 'Mitterdorf', '', '', '', 'AT', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14455', 'Orfanidis Vasilios', '8 Vogatsikou Street', '', 'Thessaloniki', '', '', '', 'GR', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14471', 'Kuze Lenk SPOL.S.R.O.', 'Presovsko 5', '', 'Pilsen', '', '', '', 'CZ', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14478', 'Esbjerg Skind & Pelz  N/V', 'Torvegade 37', '', 'Esbjerg', '', '', '', 'DK', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14528', 'Junge Mode  Auer', 'Salzburger Platz 21C', '', 'Kaprun', '', '', '', 'AT', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('14571', 'V M C Jeans & Sportswear', 'Rindermarkt 8', '', 'Zuerich', '', '', '', 'CH', '', '', '', '', '', '', '', 'AUSLAND', 'EXPORT', '', '', '');
        InsertStandardData('16429', 'Poeschel Moden', 'Schlossstr. 14', '', 'Traun', '', '', '', 'AT', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('16820', 'Huelshoff Leather-Fur-Fashion', 'Nieuwestad 93', '', 'CL Leewarden', '', '', '', 'NL', '', '', '', '', '', '', '', 'AUSLAND', 'EU', '', '', '');
        InsertStandardData('16824', 'Schweizer', 'Egerlandstr. 1', '', 'Forchheim', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('16825', 'Kalkbrener', 'Wallensteinstr. 19 a', '', 'Augsburg', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('20000', 'Blütenhaus GmbH', 'Ferdinands Höh 5', '49293', 'Bremen', 'EXW', '', '', 'DE', '', 'DE254687456', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '14 TAGE', 'HANDEL', '');
        InsertStandardData('21000', 'WEB-Shop', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('52700', 'Karstadt Dortmund', 'Westenhellweg 30-36', '44137', 'Dortmund', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('52701', 'Karstadt Köln', 'Breite Straße 103-135', '50667', 'Köln', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('52702', 'Karstadt Offenburg', 'Lindenplatz 3', '77652', 'Offenburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('52703', 'Karstadt Wiesbaden', 'Kirchgasse 35-43', '65183', 'Wiesbaden', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53604', 'Karstadt Lübeck', 'Königstraße 54+56', '23552', 'Lübeck', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53606', 'Karstadt Augsburg', 'Bürgerm.-Fischer-Straße 6', '86150', 'Augsburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53607', 'Karstadt Dresden', 'Prager Str. 12', '01069', 'Dresden', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53608', 'Karstadt Leipzig', 'Am Neumarkt 38', '04109', 'Leipzig', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53609', 'Karstadt Berlin', 'Schloßstraße 7-10', '12163', 'Berlin', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53611', 'Karstadt Bremen', 'Obernstraße 5-33', '28195', 'Bremen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53612', 'Karstadt Halle', 'Mansfelder Straße 14', '06108', 'Halle', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53613', 'Karstadt Berlin', 'Herrmannplatz', '10967', 'Berlin', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53614', 'Karstadt Essen', 'Kaiserplatz 147-159', '45127', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53615', 'Karstadt Hamburg', 'Mönckebergstraße 16', '20095', 'Hamburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53617', 'Karstadt Dortmund', 'Westenhellweg 30-36', '44137', 'Dortmund', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53626', 'Karstadt Nürnberg', 'Königstraße 14', '90402', 'Nürnberg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53627', 'Karstadt Berlin', 'Herrmanplatz', '10967', 'Berlin', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53631', 'Karstadt Karlsruhe', 'Kaiserstraße 147-159', '76133', 'Karlsruhe', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53635', 'Karstadt Hamburg', 'Schloßmühlendamm 2', '21073', 'Hamburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53636', 'Karstadt Hamburg', 'Wandsbecker Marktstraße 63', '22041', 'Hamburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53637', 'Karstadt Essen', 'Theodor-Althoff-Straße 2', '45133', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53639', 'Karstadt Stuttgart', 'Königstraße 27-29', '70173', 'Stuttgart', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53641', 'Karstadt Trier', 'Simeonstraße 46', '54290', 'Trier', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53643', 'Karstadt Göttingen', 'Groner Straße 43-47', '37073', 'Göttingen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53645', 'Karstadt Rosenheim', 'Münchener Straße 12', '83022', 'Rosenheim', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53646', 'Karstadt Gießen', 'Seltersweg 64', '35390', 'Gießen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53650', 'Karstadt Saarbrücken', 'Bahnhofstraße 15', '66111', 'Saarbrücken', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53658', 'Karstadt Magdeburg', 'Breiter Weg 128', '39104', 'Magdeburg', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53660', 'Karstadt Bielefeld', 'Bahnhofstr. 15-17', '33602', 'Bielefeld', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53661', 'Karstadt Essen', 'Kaiserplatz 147-159', '45127', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('53662', 'Karstadt Münster', 'Salzstraße 47-50', '48143', 'Münster', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('54781', 'Karstadt Essen', 'Theodor-Althoff-Straße 2', '45133', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', 'Joachim Stenger', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('54782', 'Karstadt Essen', 'Theodor-Althoff-Straße 2', '45133', 'Essen', '', '', '', 'DE', '', 'DE811167998', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', 'LM');
        InsertStandardData('90000', 'Peek & Cloppenburg KG', 'Poensgenstr. 25', '40764', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', 'Postfach 104142', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('90001', 'Peek & Cloppenburg KG', 'Berliner Allee 8', '40212', 'Düsseldorf', 'LIEFERUNG', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('90002', 'Peek & Cloppenburg KG', '', '40764', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90003', 'Peek & Cloppenburg KG', '', '', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90004', 'Peek & Cloppenburg KG', '', '', 'Langen', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90005', 'Peek & Cloppenburg KG', '', '', 'Homburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('90006', 'Peek & Cloppenburg KG', '', '', 'Dornstadt', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93000', 'Peek & Cloppenburg KG', 'Berliner Allee 1', '40212', 'Düsseldorf', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93001', 'Peek & Cloppenburg KG', 'Hindenburgstr. 27-33', '41061', 'Mönchengladbach', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93002', 'Peek & Cloppenburg KG', 'Breslauer Str. 2-4', '41460', 'Neuss', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93005', 'Peek & Cloppenburg KG', 'Kettwiger Str. 37', '45127', 'Essen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93006', 'Peek & Cloppenburg KG', 'Schaumburgerstr. 10', '45657', 'Recklinghausen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93007', 'Peek & Cloppenburg KG', 'Wall 8-9', '42103', 'Wuppertal        ', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93008', 'Peek & Cloppenburg KG', 'Postfach 40 04 02', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93009', 'Peek & Cloppenburg KG', 'Elberfelder Str. 3-7', '58585', 'Hagen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93010', 'Peek & Cloppenburg KG', 'Westenhellweg 1', '43383', 'Dortmund', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93011', 'Peek & Cloppenburg KG', 'Lange Str. 45', '44532', 'Lünen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93012', 'Peek & Cloppenburg KG', 'Rathausplatz 42', '59423', 'Unna', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93013', 'Peek & Cloppenburg KG', 'Postfach 40 04 02', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93014', 'Peek & Cloppenburg KG', 'Humboldtring 15', '45472', 'Mühlheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93015', 'Peek & Cloppenburg KG', 'Berliner Platz 2', '46395', 'Bocholt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93016', 'Peek & Cloppenburg KG', 'Centroallee 129', '46047', 'Oberhausen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93017', 'Peek & Cloppenburg KG', 'Borsigallee 26', '60388', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93018', 'Peek & Cloppenburg KG', 'Hermesstr. ', '63263', 'Neu Isenburg     ', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93019', 'Peek & Cloppenburg KG', 'Main-Taunus-Zentrum', '65843', 'Sulzbach/Taunus', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93020', 'Peek & Cloppenburg KG', 'Seltersweg 40', '35390', 'Gießen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93021', 'Peek & Cloppenburg KG', 'Am Brand 38', '55116', 'Mainz', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93022', 'Peek & Cloppenburg KG', 'Friedrichstr. 34-38', '65185', 'Wiesbaden', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93023', 'Peek & Cloppenburg KG', 'Herstallstr. 17-21', '63739', 'Aschaffenburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93024', 'Peek & Cloppenburg KG', 'Rhein-Neckar-Zentrum', '68519', 'Viernheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93025', 'Peek & Cloppenburg KG', 'Im Zollhof 4', '67061', 'Ludwigshafen', '', '', '', 'DE', '', 'DE121287018', '', 'Rhein Galerie', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93026', 'Peek & Cloppenburg KG', 'Schloßstr. 123-125', '12163', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93027', 'Peek & Cloppenburg KG', 'Tauentzienstr. 19', '10789', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93028', 'Peek & Cloppenburg KG', 'Chausseestr. 1', '15745', 'Wildau', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93029', 'Peek & Cloppenburg KG', 'Petersstr. 17-23', '04109', 'Leipzig', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93030', 'Peek & Cloppenburg KG', 'Kavalierstraße 49', '06844', 'Dessau', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93031', 'Peek & Cloppenburg KG', 'Zeil 71-75', '60313', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93032', 'Peek & Cloppenburg KG', 'O 3 6-8', '68161', 'Mannheim ', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93033', 'Peek & Cloppenburg KG', 'Lammstr. 2-8', '76133', 'Karlsruhe        ', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93034', 'Peek & Cloppenburg KG', 'Bahnhofstr. 44-46', '66111', 'Saarbrücken', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93035', 'Peek & Cloppenburg KG', 'Kleiner Markt 59', '66740', 'Saarlouis', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93036', 'Peek & Cloppenburg KG', 'Uhlandstr. 7', '66424', 'Homburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93037', 'Peek & Cloppenburg KG', 'Bahnhofstr. 8', '89073', 'Ulm', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93038', 'Peek & Cloppenburg KG', 'Bahnhofstr. 26', '86150', 'Augsburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93039', 'Peek & Cloppenburg KG', 'Max-Josefs-Platz 7', '83022', 'Rosenheim', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93040', 'Peek & Cloppenburg KG', 'Nürnberger Str. 2-4', '91052', 'Erlangen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93041', 'Peek & Cloppenburg KG', 'Merseburgerstr. ', '06254', 'Günthersdorf', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93042', 'Peek & Cloppenburg KG', 'Postfach 51 04 55', '13364', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93044', 'Peek & Cloppenburg KG', 'Wöhlerstr. 7', '51373', 'Leverkusen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93045', 'Peek & Cloppenburg KG', 'Marienstr. 9', '52249', 'Eschweiler', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93046', 'Peek & Cloppenburg KG', 'Theresienhöhe 16', '50354', 'Hürth', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93047', 'Peek & Cloppenburg KG', 'Postfach 40 04 02', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93048', 'Peek & Cloppenburg KG', 'Klosterwall 5', '42651', 'Solingen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93049', 'Peek & Cloppenburg KG', 'Mittelstr. 44-48', '40721', 'Hilden', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93050', 'Peek & Cloppenburg KG', 'Wilmersdorfer Str. 109', '10627', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93051', 'Peek & Cloppenburg KG', 'Fackelstr. 1', '67655', 'Kaiserslautern', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93052', 'Peek & Cloppenburg KG', 'Weichser Weg 5', '94242', 'Regensburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93053', 'Peek & Cloppenburg KG', 'Hauptstr. 150-154', '51465', 'Bergisch-Gladbach', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93054', 'Peek & Cloppenburg KG', 'Postfach 40 04 02', '40244', 'Langenfeld', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93055', 'Peek & Cloppenburg KG', 'Kölner Str. 69-81', '53840', 'Troisdorf', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93056', 'Peek & Cloppenburg KG', 'Am Markt 15', '63450', 'Hanau', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93057', 'Peek & Cloppenburg KG', 'Limescorso 8', '60439', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93058', 'Peek & Cloppenburg KG', 'Postfach 15 02 u.15 03', '63205', 'Langen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93059', 'Peek & Cloppenburg KG', 'Richard-Matthaei-Platz 1', '59065', 'Hamm', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93060', 'Peek & Cloppenburg KG', 'Gerlachstr. ', '14480', 'Potsdam', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93061', 'Peek & Cloppenburg KG', 'Ollenhauerstr. 6', '80997', 'München', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93064', 'Peek & Cloppenburg KG', 'Postfach 51 04 55', '13364', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93079', 'Peek & Cloppenburg KG', 'Marzahner Promenade 1', '12679', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('93080', 'Peek & Cloppenburg KG', 'Hohenfelder Str. 22', '56068', 'Koblenz', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93081', 'Peek & Cloppenburg KG', 'Am Bahnhof 40', '57072', 'Siegen', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93082', 'Peek & Cloppenburg KG', 'Gutenbergstr. 5', '64331', 'Weiterstadt', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93083', 'Peek & Cloppenburg KG', 'Wirteltorplatz 7', '52349', 'Düren', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93084', 'Peek & Cloppenburg KG', 'Europa-Allee 6', '60327', 'Frankfurt', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93085', 'Peek & Cloppenburg KG', 'Königstr. 12', '70173', 'Stuttgart', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93156', 'Peek & Cloppenburg KG', 'Schildergasse 65-67', '50667', 'Köln', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93792', 'Peek & Cloppenburg KG', 'Johannisthaler Chaussee 295-327', '12351', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93793', 'Peek & Cloppenburg KG', 'Stummplatz 1', '66538', 'Neunkirchen', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93794', 'Peek & Cloppenburg KG', 'Louisenstr. 21', '61348', 'Bad Homburg', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93795', 'Peek & Cloppenburg KG', 'Postfach 51 04 55', '13364', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93796', 'Peek & Cloppenburg KG', 'Leipziger Str. 12-13', '10117', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93797', 'Peek & Cloppenburg KG', 'Leipziger Str. 17-18', '06108', 'Halle/Saale', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93798', 'Peek & Cloppenburg KG', 'Klosterstr. 3', '13581', 'Berlin', '', '', '', 'DE', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('93800', 'Peek & Cloppenburg KG', 'Edisonstraat 115', '2723 RT', 'Zoetermeer', '', '', '', 'NL', '', 'DE121287018', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('94000', 'Peek & Cloppenburg KG (Nord)', 'Mönckebergstr. 8', '20095', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94001', 'Peek & Cloppenburg KG', 'Osdorfer Landstr. 131', '22609', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94002', 'Peek & Cloppenburg KG', 'Senefelder-Ring 50-54', '21465', 'Reinbek', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94050', 'Peek & Cloppenburg KG', 'Mönckebergstr. 8', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94100', 'Peek & Cloppenburg KG', 'Mönckebergstr. 8', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94101', 'Peek & Cloppenburg KG', 'Markt 1', '23552', 'Lübeck', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94102', 'Peek & Cloppenburg KG', 'Prager Str. 10', '01069', 'Dresden', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94103', 'Peek & Cloppenburg KG', 'Mönckebergstr. 8', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94104', 'Peek & Cloppenburg KG', 'Heiligengeiststr. 11-18', '21335', 'Lüneburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94105', 'Peek & Cloppenburg KG', 'Mönckebergstr. 8', '20095', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94106', 'Peek & Cloppenburg KG', 'Osdorfer Landstraße 131', '22609', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94107', 'Peek & Cloppenburg KG', 'Sophienblatt 20', '24103', 'Kiel', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94108', 'Peek & Cloppenburg KG', 'Bahnhofstr. 10', '33602', 'Bielefeld', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94109', 'Peek & Cloppenburg KG', 'Ossenreyerstr. 51', '18439', 'Stralsund', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94110', 'Peek & Cloppenburg KG', 'Heegbarg 33', '22391', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94111', 'Peek & Cloppenburg KG', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94112', 'Peek & Cloppenburg KG', 'Berliner Allee 34', '22850', 'Norderstedt', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94113', 'Peek & Cloppenburg KG', 'Holm 55', '24937', 'Flensburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94114', 'Peek & Cloppenburg KG', 'Kupferhof 4', '21029', 'Hamburg', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94115', 'Peek & Cloppenburg KG', 'Ludgeristr. ', '48143', 'Münster', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94116', 'Peek & Cloppenburg KG', 'Neumarkt 1', '09111', 'Chemnitz', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94117', 'Peek & Cloppenburg KG', 'Karmarschstr. 19', '30159', 'Hannover', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94118', 'Peek & Cloppenburg KG', 'Kröpeliner Str. ', '18055', 'Rostock', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94119', 'Peek & Cloppenburg KG', 'Hans-Bredow-Str. 19', '29292', 'Bremen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94120', 'Peek & Cloppenburg KG', 'Obernstr. 44', '29292', 'Bremen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94121', 'Peek & Cloppenburg KG', 'Alter Dorfweg 30-50', '29292', 'Bremen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94122', 'Peek & Cloppenburg KG', 'Nikolaiort 5', '49074', 'Osnabrück', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94123', 'Peek & Cloppenburg KG', 'Schuhstr. 13-14', '38100', 'Braunschweig', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94124', 'Peek & Cloppenburg KG', 'Westernstr. 31-33', '33098', 'Paderborn', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('94125', 'Peek & Cloppenburg KG', 'Königsplatz 55', '34117', 'Kassel', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('AMEX', 'Zahlungsmittel', '', '', '', '', '', '', 'DE', '', '', '', '', '', '', '', 'AUSLAND', 'INLAND', '', '', '');
        InsertStandardData('BAR', 'Zahlungsmittel Bar', '', '', '', '', '', '', 'DE', '', '', '', '', '', '', '', 'AUSLAND', 'INLAND', '', '', '');
        InsertStandardData('CP-DEB-VORL', 'CP Debitorenvorlage', '', '', '', '', '', '', '', '', '', '', '', '', 'DEU', '', '', 'INLAND', '', '', '');
        InsertStandardData('CP-VERB-VORL', 'CP Verbrauchervorlage', '', '', '', '', '', '', '', '', '', '', '', '', 'DEU', '', '', 'INLAND', '', '', '');
        InsertStandardData('D00070', 'BEDAV', 'Bornaer Straße 20', '04288', 'Liebertwolkwitz', '', '', '', 'DE', '', '', '', '', '', 'DEU', '', '', '', '', '', '');
        InsertStandardData('D00120', 'LOWA Beikirchner GmbH', 'Glocknerstr. 4 A', '9900', 'Nussdorf', '', '', '', 'AT', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('D00130', 'LOWA WM-Sport', 'Markt 113', '5441', 'Abtenau', '', '', '', 'AT', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('D00140', 'LOWA Zaisenberger Schuhhaus', 'Pichl 40', '8984', 'Kainisch', '', '', '', 'AT', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('D00160', 'Helmut Müller', 'Ringrasse 2', '04299', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'EXPORT', '1M(8T)', '', '');
        InsertStandardData('D00180', 'Schuhhaus Müller GmbH', 'Chemnitzerstr. 74', '04289', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00190', 'Modehaus Müller', 'Modehausstrasse 13', '04288', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00200', 'Modehaus Fischer ', '', '04299', 'Leipzig', 'CFR', '', '', 'DE', '01', '', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00220', 'Max Mustermann', 'Mustermannstraße 11', '012345', 'Musterort', 'LIEFERUNG', '', '', 'DE', '', '', '', '', '', 'ENU', '', 'INLAND', 'INLAND', '14 TAGE', '', '');
        InsertStandardData('D00230', 'Peter Lustig', 'Nonnenstraße 34', '04229', 'Leipzig', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '14 TAGE', '', '');
        InsertStandardData('D00250', 'Thomas Sieveking', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('D00260', 'Thomas Sieveking', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('D00270', 'Thomas Sieveking', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('D00280', 'Test 123', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('D00290', 'Test', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertStandardData('D00300', 'Fashion AG', '', '', '', 'EXW', '', '', '', '', '', '', '', '', '', '', 'EU', 'EU', '14 TAGE', '', '');
        InsertStandardData('D00310', 'Clinton Großhandels GmbH', 'Postfach 80', '15363', ' Dahlwitz-Hoppegarten', 'EXW', '', '', 'DE', '', 'DE813877006', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('D00330', 'Testdebitor', 'Teststraße', '00000', 'Testort', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'EU', 'BBL', '', '');
        InsertStandardData('DEBI', 'Laredo Jeans & Sportswear', 'Bleichstrasse 42', '', 'Wiesbaden', '', '', '', 'DE', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
        InsertStandardData('EC-KARTE', 'Zahlungsmittel EC-Karte', '', '', '', '', '', '', 'DE', '', '', '', '', '', '', '', 'AUSLAND', 'INLAND', '', '', '');
        InsertStandardData('EURO CARD', 'Zahlungsmittel', '', '', '', '', '', '', 'DE', '', '', '', '', '', '', '', 'AUSLAND', 'INLAND', '', '', '');
        InsertStandardData('GUTSCHEIN', 'Zahlungsmittel', '', '', '', '', '', '', 'DE', '', '', '', '', '', '', '', 'AUSLAND', 'INLAND', '', '', '');
        InsertStandardData('IC_FN_AG', 'Fashion AG', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('IC_FN_GMBH', 'Fashion GmbH', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '', '', '');
        InsertStandardData('IC1020', 'Cronus Cardoxy Sales', 'Ligeudvej 24', 'DK-2100', 'København Ø', '', '', 'DKK', 'DK', '', '34192020', '', '', '', 'DAN', '', 'AUSLAND', 'EU', '1M(8T)', '', '');
        InsertStandardData('IC1030', 'Cronus Cardoxy Procurement', 'Geradeausweg 77', 'DE-20097', 'Hamburg', '', '', '', 'DE', '', '111111111', '', '', '', 'DEU', '', 'INLAND', 'INLAND', '1M(8T)', '', '');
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
        CreateCustomerGroup(BETFNCustomerGroup, '01', ' Sport Großkunden');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '02', 'Franchise Stores');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '03', 'Multilabel');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '04', 'Shop in Shop Systeme');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '05', 'Boutiquen');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '06', 'Marktplatz');
        Clear(BETFNCustomerGroup);
        CreateCustomerGroup(BETFNCustomerGroup, '07', 'Aufkäufer Restware');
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
        InsertFashionData('52700', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '232', '004', 'KARSTADT', '', true);
        InsertFashionData('52701', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '162', '004', 'KARSTADT', '', true);
        InsertFashionData('52702', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '317', '004', 'KARSTADT', '', true);
        InsertFashionData('52703', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '196', '004', 'KARSTADT', '', true);
        InsertFashionData('53604', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '165', '02', 'KARSTADT', '', true);
        InsertFashionData('53606', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '247', '004', 'KARSTADT', '', true);
        InsertFashionData('53607', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '271', '07', 'KARSTADT', '', true);
        InsertFashionData('53608', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '300', '01', 'KARSTADT', '', true);
        InsertFashionData('53609', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '112', '01', 'KARSTADT', '', true);
        InsertFashionData('53611', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '107', '02', 'KARSTADT', '', true);
        InsertFashionData('53612', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '253', '01', 'KARSTADT', '', true);
        InsertFashionData('53613', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '101', '01', 'KARSTADT', '', true);
        InsertFashionData('53614', '54781', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '129', '02', 'KARSTADT', '', true);
        InsertFashionData('53615', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '149', '02', 'KARSTADT', '', true);
        InsertFashionData('53617', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '119', '02', 'KARSTADT', '', true);
        InsertFashionData('53626', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '176', '004', 'KARSTADT', '', true);
        InsertFashionData('53627', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '101', '01', 'KARSTADT', '', true);
        InsertFashionData('53631', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '158', '01', 'KARSTADT', '', true);
        InsertFashionData('53635', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '148', '02', 'KARSTADT', '', true);
        InsertFashionData('53636', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '150', '02', 'KARSTADT', '', true);
        InsertFashionData('53639', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '320', '02', 'KARSTADT', '', true);
        InsertFashionData('53641', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '261', '02', 'KARSTADT', '', true);
        InsertFashionData('53643', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '141', '02', 'KARSTADT', '', true);
        InsertFashionData('53645', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '184', '07', 'KARSTADT', '', true);
        InsertFashionData('53646', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '139', '004', 'KARSTADT', '', true);
        InsertFashionData('53650', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '186', '02', 'KARSTADT', '', true);
        InsertFashionData('53658', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '301', '01', 'KARSTADT', '', true);
        InsertFashionData('53660', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '103', '004', 'KARSTADT', '', true);
        InsertFashionData('53661', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '129', '004', 'KARSTADT', '', true);
        InsertFashionData('53662', '53637', 90, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '174', '004', 'KARSTADT', '', true);
        InsertFashionData('90001', '90001', 10, '', '', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '90001', '', '03', 'PEEK&KLOPP', '', true);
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
        InsertFashionData('D00280', '90003', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '', '', '', '', true);
        InsertFashionData('D00290', '90003', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '10200', '', '', '', '000', true);
        InsertFashionData('10000', '', 90, '11', '04', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '02', 'BEDAV', '', false);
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
        InsertFashionData('20000', '', 0, '11', '01', '006', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('21000', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('53637', '53637', 20, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '', '', '004', 'KARSTADT', '', false);
        InsertFashionData('54781', '54781', 20, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '54782', '', '004', 'KARSTADT', '', false);
        InsertFashionData('54782', '', 10, '', '', '', Customer."BET FN Customer Type"::"Retail Customer", '', '', '004', 'KARSTADT', '', false);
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
        InsertFashionData('94111', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '94000', '791', '', '', '', false);
        InsertFashionData('AMEX', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('BAR', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('CP-DEB-VORL', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('CP-VERB-VORL', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00070', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00160', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00180', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00190', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00200', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00220', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('D00230', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00250', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('D00260', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('D00270', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('D00300', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('D00310', '', 90, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('D00330', '', 90, '11', '03', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '000', false);
        InsertFashionData('DEBI', '', 0, '', '', '005', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('EC-KARTE', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('EURO CARD', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('GUTSCHEIN', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('IC_FN_AG', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
        InsertFashionData('IC_FN_GMBH', '', 0, '', '', '', Customer."BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', '', false);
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
        AddCustomerBlockReasonCode('D00250', '000');
        AddCustomerBlockReasonCode('D00260', '000');
        AddCustomerBlockReasonCode('D00270', '000');
        AddCustomerBlockReasonCode('D00310', '000');
        AddCustomerBlockReasonCode('D00330', '000');
    end;


}

