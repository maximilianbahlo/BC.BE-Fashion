codeunit 50534 "BET FN Create Vendor"
{
    trigger OnRun()
    begin
        CreateVendors();
        AddVendorTypes();
        AddUseVendorColours();
    end;

    var
        Vendor: Record Vendor;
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
    local procedure InsertData(No: Code[20]; Name: Text[100]; Address: Text[100];
    PostCode: Code[20]; City: Text[30]; County: Text[30]; Contact: Text[100];
    CurrencyCode: Code[10]; CountryRegionCode: Code[10];
    VATRegistrationNo: Text[20]; TerritoryCode: Code[10];
    LocationCode: Code[10]; Address2: Text[50]; GLN: Code[13];
    PurchaserCode: Code[20]; PaymentTermsCode: Code[10];
    ShipmentMethodCode: Code[10]; VendorPostingGroup: Code[20];
    GenBusPostingGroup: Code[20]; EDIPartnerCode: Code[10])
    var
        DemoDataSetup: Record "BET FN Demo Data Setup";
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
    begin
        InsertData('70001', 'Gardeur AG', 'Alsstraße 155', '41063', 'Mönchengladbach', '', 'Fr. Müller', '', 'DE', 'DE120435399', '', '01', '', '', '', '14 TAGE', 'DDP', 'INLAND', 'INLAND', '001');
        InsertData('70002', 'Puma AG', 'Wuerzburger Strasse 13', '91074', 'Herzogenaurach', '', 'Andrea Kirsch', '', 'DE', 'DE132490658', '', '01', '', '', '', '21 TAGE', 'DDP', 'INLAND', 'INLAND', '');
        InsertData('70003', 'BLUHM-KÖLN Bekleidungs-', 'Hansestr. 101', '51149', 'Köln Porz', '', '', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70004', 'Eastpak Europe InterINLAND', 'Fountain Business Park - Building nr 3', 'BE-2880', 'Bornem', '', '', '', 'BE', '', '', '01A', 'C. VanKerckhovenstraat 110', '', '', '14 TAGE', 'FOB', 'AUSLAND', 'EU', '');
        InsertData('70005', 'Strenesse AG', 'Eichendorffplatz 13', '86720', 'Noerdlingen', '', 'Vanessa Klein', '', 'DE', '', '', '01', '', '', '', '1M(8T)', '', 'INLAND', 'INLAND', '');
        InsertData('70007', 'Bültel Bekleidungswerke', 'Rheiner Straße 28', '48499', 'Salzbergen', '', 'Simone Gärtner', '', 'DE', 'DE117330232', '', '01', '', '', '', '1M(8T)', 'EXW', 'INLAND', 'INLAND', 'ENU');
        InsertData('70008', 'Clinton Großhandels GmbH', 'Postfach 80', '15363', ' Dahlwitz-Hoppegarten', '', 'Barbara Schneider', '', 'DE', 'DE813877006', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70009', 'CHEVIREX Leather Fashion GmbH', 'Hahnstraße 8', '49835', 'Lohne Wietmarschen', '', 'Vincent Große', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70010', 'Seidensticker GmbH', 'Herforder Str. 182-194', '33609', 'Bielfeld', '', 'Wolfgang Kruse', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70011', 'Burton Life Style GmbH', 'Donaustr. 49', '80469', 'München', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70012', 'Willy Bogner GmbH + CO.KG.A.A.', 'Sankt-Veit-Str. 4', '81673', 'München', '', 'Marie Wachmann', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70013', 'Eterna Mode GmbH', 'Innstraße 79-81', '94036', 'Passau', '', '', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70014', 'Fruit of the Loom', 'Feldstraße 11', '24568', 'Kaltenkirchen', '', '', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70015', 'Elégance, Rolf Offergelt GmbH', 'Jülicher Straße 306', '52070', 'Aachen', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'CIF', 'INLAND', 'INLAND', '');
        InsertData('70016', 'Triumph InterINLAND AG', 'Marssraße 40', '80335', 'München', '', '', '', 'DE', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70017', 'NORTHLAND GMBH', 'Elisabethinergasse 22', 'A-8020', 'Graz', '', '', '', 'AT', '', '', '01A', '', '', '', '7 TAGE', 'FOB', 'AUSLAND', 'EU', '');
        InsertData('70018', 'Oberalp AG/SpA', 'Via Negrelli 6', '39100', 'Bozen-Bolzano', '', '', '', 'IT', '', '', '03', '', '', '', '14 TAGE', 'FOB', 'AUSLAND', 'EU', '');
        InsertData('70019', 'Jet Set Distribution Concept', 'Hauptstraße', 'CH-75', '0  St.Moritz', '', '', '', 'CH', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'AUSLAND', 'EXPORT', '');
        InsertData('70020', 'TOM TAILOR GmbH', 'Garstedter Weg 14', '22453', 'Hamburg', '', '', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70021', 'Mascot InterINLAND GmbH', 'Neustadt 10', '24939', 'Flensburg', '', '', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70022', 'Paul H. Kübler GmbH & Co. KG', 'Jacob-Schüle-Str. 11-25', '73655', 'Plüderhausen', '', '', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70023', 'Müller &  Koch GmbH & Co. KG', 'Am Wolfsgarten 8', '95511', 'Mistelbach', '', 'Franziska Lorenz', '', '', '', '', '01', '', '', '', '7 TAGE', 'DDP', '', '', '');
        InsertData('70024', 'HUGO BOSS TICINO SA', 'Via Sant Apolonia 32', 'CH-6877', 'Coldrerio', '', '', '', 'CH', '', '', '01A', '', '', '', '7 TAGE', 'FOB', 'AUSLAND', 'EXPORT', '');
        InsertData('70025', 'ZERO Modehandels GmbH', 'Hemelinger str. 16-18', '49293', 'Bremen', '', '', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70026', 'Buffalo Boots GmbH', 'Rüdesheimer Str. 51', 'D - 65239', 'Hochheim am Main', '', 'Christiane Meuser', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70027', 'The H.D. Lee GmbH', 'Emil-Hoffmann-Str.55-59', '50996', 'Köln', '', 'Andreas Baumann', '', 'DE', '', '', '01A', '', '', '', '21 TAGE', 'CIF', 'INLAND', 'INLAND', '');
        InsertData('70028', 'MAC Mode GmbH & CO.KGaA', 'Industriestr. 2', '93192', 'Wald/Roßbach', '', 'Monika Büscher', '', 'DE', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70029', 'Work in Progress', 'Hegenheimer Str. 16', '79576', 'Weil am Rhein', '', 'Reiner Grathwohl', '', 'DE', '', '', '01', '', '', '', '1M(8T)', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70030', 'Codello GmbH', 'Bahnhofstraße 8C', '82229', 'Seefeld', '', 'Daniel Hartmann', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70031', 'Kitan (Europe) GmbH', 'Münsterstr. 304', '40470', 'Düsseldorf', '', '', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70032', 'Mustang Jeans  GmbH', 'Austr. 10', '74653', 'Künzelsau', '', '', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70033', 'Nashville', 'Ansbacher Str. 2', '90513', 'Zirndorf', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70034', 'Taschenkaufhaus GmbH', 'Riemannstraße 29b', '04107', 'Leipzig', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70035', 'Leineweber GmbH & Co. KG', 'Wittekindstraße 16-18', '32051', 'Herford', '', 'Winfried Weber', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70036', 'Dr. Rehfeld Handelsgesellschaft mbH', 'Winsbergring 25', '22525', 'Hamburg', '', 'Claudia Peters', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70048', 'Lodenfrey Menswear GmbH', 'Daimlerstr. 25', '85748', 'Graching', '', 'Markus Kranz', '', 'DE', '', '', '01A', '', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70049', 'Fashion GmbH & Co. KG', 'Burgallee 50', '22525', 'Hamburg', '', '', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70100', 'Falke KG', 'P.O. Box 1109', '57376', 'Schmallenberg', '', 'Sebastian Pranke', '', 'DE', '', '', '01', '', '', '', '7 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70102', 'Hudson Kunert Vertriebs GmbH', 'Julius-Kunert-Str. 49', '87509', 'Immenstadt', '', '', '', 'DE', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('70200', 'Roeckl Handschuhe&Accessoires', 'Isartalstraße 49', '80469', 'München', '', '', '', 'DE', '', '', '01A', 'Am Roecklplatz', '', '', '14 TAGE', 'FOB', 'INLAND', 'INLAND', '');
        InsertData('70300', 'Eisbär Sportmoden GmbH', 'Hauptstraße 15', 'A-4101', 'Feldkirchen/Donau', '', 'Bert Grimmig', '', '', '', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'EU', 'EU', '');
        InsertData('70301', 'Hereiha Textil GmbH', 'Leipziger Str. 39', '09232', 'Hartmannsdorf', '', 'Fr. Thomä', '', '', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', '', '', '');
        InsertData('70302', 'YKK DEUTSCHLAND GmbH', '', '63533', 'Mainhausen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('70303', 'Schoeller Textil AG', 'Bahnhofstrasse 17', '9475', 'Sevelen', '', '', '', 'CH', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('70304', 'Karl Gröger', 'Bahnhofstraße 6', '08412', 'Werdau', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('70305', 'Pontetorto Spa', 'Via Roma 23', '59013', 'Montemurlo PO', '', '', '', 'IT', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('70308', 'Peter Paul', '', '', '', '', '', '', '', '', '', '01', '', '', 'JH', '14 TAGE', 'CIF', 'INLAND', 'EXPORT', 'DEU');
        InsertData('70309', 'Amitoso', 'Endersstraße 12', '04229', 'Leipzig', '', '', '', 'DE', '', 'NO', '', '', '', '', '', '', '', '', 'DEU');
        InsertData('70310', 'KY', '', '', 'Shen Zhen', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('70311', 'Granville Textile Ltd.', 'Ningbo Road 231c', '', 'Zhuhai', '', '', '', 'CN', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('70312', 'Main Axis InterINLAND Ltd.', 'House-36, Road-18, Sector-7', '1230', 'Dhaka', '', '', '', 'BD', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('70313', 'China Textiles Ltd.', '23-A, Jinrun Building, No. 6019', '', 'Shen Zhen', '', '', '', 'CN', '', '', '', 'Shennan Road', '', '', '', '', '', '', '');
        InsertData('70314', 'Autohaus Mustermann', 'Musterstraße 4', '00000', 'Musterstadt', '', 'Herr Mustermann', '', 'DE', 'DE355234345', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('70315', 'Fashiontest Kreditor', 'Buchungsweg 2', '04229', 'Leipzig', '', '', 'USD', 'DE', '', '', '', '', '', '', '14 TAGE', '', 'EU', 'EU', '');
        InsertData('70318', 'Jürgen Gerlach', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71000', 'adidas AG', 'Adi-Dassler-Straße 1-2', '22417', 'Herzogenaurauch', '', '', '', 'DE', '', '', '01', '', '', '', '14 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', '');
        InsertData('71001', 'Fashion Trading AG', 'Im Industriegebiet 2-14', '40593', 'Düsseldorf', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71002', 'HUGO BOSS AG', 'Dieselstraße 12', '72555', 'Metzingen', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71003', 'Lange Oberbekleidung OHG', 'Randstr. 2-20', '60320', 'Frankfurt/Main', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71004', 'Sports & Servicing GmbH', 'Am grünen Feld 172', '20097', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71005', 'ESCADA', 'Uferweg 8', '', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71006', 'Herrenausstattung KG', 'Sievekingplatz 10', '', 'Hamburg', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71007', 'New Balance Germany Inc.', 'Lange Straße 116', '82216', 'Gernlinden', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71008', 'Accessoire KG', 'Münsterland Allee 22', '', 'Herne', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('71009', 'Platzangst', 'progressive freeride GmbH', '99817', 'Eisenach', '', '', '', 'DE', '', '', '', 'Am Goldberg 2', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('80300', 'Kneissl & Friends GmbH', 'Ladestr. 2-10', 'AT-6330', 'Kufstein', '', '', '', 'AT', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('80400', 'Killtec', 'Zimmererstr. 5', '21244', 'Buchholz', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('80553', 'Opatek', 'Günesli Baglar Mah.', '34540', 'Istanbul', '', '', 'USD', 'TR', '', '', '', 'Yalcin Kores Cad.', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('80663', 'Noor Leather Garments', 'Plot 47, Sector 7-A', '', 'Karachi', '', '', 'USD', 'PK', '', '', '', 'Tannery Zone, Korangi Ind.Area', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('80679', 'Ittehad Impex', 'Teypura Chowk, Mubarik Pu', '', 'Sialkot', '', '', 'USD', 'PK', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'EXPORT', '');
        InsertData('80717', 'Hafeez Shafi', 'Dobong-Gu', '', 'Karachi', '', '', 'USD', 'PK', '', '', '', 'Postfach 4524', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('80771', 'Dermis', '', '', 'Bornova-Izmir', '', '', 'USD', 'TR', '', '', '', 'Universite Cad. 374/1', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('80814', 'Shin Woo Co. Ltd.', '143-39, Shin II Build.', '', 'Seoul', '', '', 'USD', 'KR', '', '', '', 'Samsung Dong, Kang Nam-Gu', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81049', 'Fashion Factory', 'A-292, Okhla Indl.', '110020', 'Neu-Delhi', '', '', 'USD', 'IN', '', '', '', 'Area Phase - I', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81116', 'E.A.E. Trading Co., Ltd.', '228-48 Jayang-Dong', '', 'Seoul', '', '', 'USD', 'KR', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81142', 'Lesli B.V. Import-Export', 'Postfach 49', '', 'Lichtenvoorde', '', '', '', 'NL', '', '', '', 'Galileistraat 10-7131 PE', '', '', '', '', 'INLAND', 'EU', '');
        InsertData('81174', 'Phoenix Garments', 'Civic Center', '00000', 'Lahore', '', '', 'USD', 'PK', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81211', 'Mulder Verweg', 'Postfach 106', '7600', 'Almelo', '', '', '', 'NL', '', '', '', '', '', '', '', '', 'INLAND', 'EU', '');
        InsertData('81253', 'Shaoxing Leather Products', 'Xiguo, Tangnan', '', 'Zhejiang', '', '', 'USD', 'CN', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81267', 'Ken Tone', 'Baishiqiao Road', '', 'Beijing', '', '', 'USD', 'CN', '', '', '', 'Haidan District', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81275', 'Dae Ho Textile Co. , Ltd', '', '', '', '', '', 'USD', 'PK', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81288', 'Hassan Brothers', 'Postfach P. O. B.', '600001', 'Chennai', '', '', 'USD', 'IN', '', '', '01A', '', '', '', '1M(8T)', 'FOB', 'INLAND', 'EXPORT', '');
        InsertData('81301', 'Shan Wears', 'Dar House, Jinnah Street', '51310', 'Sialkot', '', 'Herr Ju Hu ', 'USD', 'PK', '', '', '01A', 'Muradia Road, Model Town', '', 'JH', '1M(8T)', 'FOB', 'AUSLAND', 'EXPORT', '');
        InsertData('81307', 'Sinoproud Co., Ltd.', 'Construction Building', '314400', 'Zhejiang', '', '', 'USD', 'CN', '', '', '', '6 Floor, Haining', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81313', 'Fine Touch Exports', '1467/A, Road No. 13', '110019', 'Neu-Delhi', '', '', 'USD', 'IN', '', '', '', 'Govindpuri', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81319', 'Sam Jung', '', '', 'Seoul', '', '', 'USD', 'KR', '', '', '', 'Yang-Jae 2Dong', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81328', 'Maxbee Corporation', 'Yatap-Dong, Pundang-Ku', '', 'Kyungki-Do', '', '', 'USD', 'KR', '', '', '', 'Seong Nam City', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81332', 'Zahur Sancho', '', '', 'Karachi', '', '', 'USD', 'PK', '', '', '', 'Plot.No. 46  Sector 7-8', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('81335', 'B.N. Enterprises', 'A-165, Preet Vihar', '110092', 'Neu-Delhi', '', '', 'USD', 'IN', '', '', '', '', '', '', '', '', 'INLAND', 'EXPORT', '');
        InsertData('90000', 'Mode-Agentur Prinz', 'Lindenstraße 12', '84567', 'Unterdingen', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('IC_FN_AG', 'Fashion AG', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('IC_FN_GMBH', 'Fashion GmbH', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('K00030', 'Ankh AG', 'Sirupminenstraße 3', '03131', 'Ankh Morpork', '', '', '', 'BD', '', '', '', '', '', '', '', '', '', '', '');
        InsertData('K00040', 'Lowa Sportschuhe GmbH', 'Hauptstrasse 19', '85305', 'Jetzendorf', '', '', '', 'DE', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('K00050', 'Lowa Socken Intersocks d.o.o', 'Reska Cesta 14', '1330', 'Kocevje', '', '', '', 'SI', '', '', '', '', '', '', '', '', 'EU', 'EU', '');
        InsertData('K00060', 'Lowa ATC Sportschuhe GmbH', 'Haupstrasse 19', '85305', 'Jetzendorf', '', '', '', '', '', '', '', '', '', '', '', '', 'INLAND', 'INLAND', '');
        InsertData('K00070', 'Alpinestars S.P.A.', 'Viale E. Fermi 5', '31011', 'Asolo (TV)', '', '', '', 'IT', '', '', '', '', '', '', '', '', 'EU', 'EU', '');
        InsertData('K00080', 'Nitro AG', 'Im Bösch 104', '6331', 'Hünenberg', '', '', '', 'CH', '', '', '', '', '', '', '', '', 'AUSLAND', 'EXPORT', '');
        InsertData('K00100', 'Olymp Bezner GmbH & Co. KG ', 'Höpfigheimer Straße 19', '74321', 'Bietigheim-Bissingen ', '', 'Johanne Schwarz', '', 'DE', 'DE302889580', '', '01', '', '', '', '21 TAGE', 'LIEFERUNG', 'INLAND', 'INLAND', 'OLYMP');
        InsertData('K00110', 'Xi Ziang', 'Xuang Lu 568', '785641', 'Shanghai', '', '', '', 'CN', '', '', '03A', '', '', '', '21 TAGE', 'FOB', 'AUSLAND', 'INLAND', '');
    end;

    /// <summary>
    /// Adds BE-terna Fashion Demo vendor types
    /// </summary>
    /// <param name="Vendor"></param>
    /// <param name="VendorNo"></param>
    /// <param name="FactoryType"></param>
    local procedure AddVendorType(var Vendor: Record Vendor; VendorNo: Code[20]; FactoryType: Option)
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