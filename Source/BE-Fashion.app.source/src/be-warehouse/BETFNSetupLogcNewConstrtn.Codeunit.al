/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
codeunit 5079213 "BET FN Setup Logc New Constrtn"
{
    // ACHTUNG: NUR Temporäre Verwendung für Testzwecke!!!!!
    // 
    // 
    // BEDAV FL 14.03.15 Neue Fkt. CreateDummyInventoryForWhseShptDocument --> um für einen WA die Mengen in der Kommissionierzone zubuchen zu können, um die MDE Kommissionierung zu testen
    // BEDAV FL 18.03.16 Neue Fkt. CreateDummyInventoryForZone, SetMinMaxValuesForBinContents --> Für Tests der Nachschubberechnung C5407679


    trigger OnRun()
    begin
        //!!CreateDummyInventoryForZone('03','RS','4711',true);
        //!!SetMinMaxValuesForBinContents('03','KM','',true,true,true);


        /*
        if not Confirm('Start Verarbeitung zur Initialisierung! Fortfahren?',false) then
          exit;
        
        "00-ScanLogistiktSetupEinricht";
        "10-LagerplatzartenErrichten";
        "30-LagerorteErrichten";
        "40-ZonenFürLagerortErrichten";
        "50-StellplätzeErrichten";
        */



        //--------------------------------------------------------------------------------------------------


        /*
        "00-ScanLogistiktSetupEinricht";
        "02-NrSerienAnlegen";
        
        //!!"03-FashionSetupEinrichtung";     //erst fr Go-Live notwendig
        
        
        "04-BenutzerEinrichtung";
        
        "10-LagerplatzartenErrichten";
        
        //!!"20-LagerklassenErrichten";       //nicht verwenden
        //!!"22-Einlagerungsvorschläge";      //nicht verwenden
        
        "30-LagerorteErrichten";
        "31-LagerortKostenstellen";
        "32-LagerKennzeichenNachbereitg";
        "33-LagermitarbeiterEinrichten";
        "40-ZonenFürLagerortErrichten";
        
        //!!"50-StellplätzeErrichten";        //erst fr Go-Live notwendig
        
        "51-StellplätzeErrichtenWAWEAU";         //Anlage der Stellplätze für WE Zone, WA Zone, Ausgleichszone
        
        "60-BehälterTypAnlegen";
        "70-Stellplatzklassifikation";
        "80-Wagenanlegen";
        //"90-ZonenGruppenVerfügBestand";       //erst fr Go-Live notwendig
        //"100-ZonenGruppeZuteilung";           //erst fr Go-Live notwendig
        */

    end;

    /// <summary>
    /// 00-ScanLogistiktSetupEinricht.
    /// </summary>
    procedure "00-ScanLogistiktSetupEinricht"()
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
    begin
        BEWarehouseSetup_LT.Reset();
        if not BEWarehouseSetup_LT.Get('') then begin
            BEWarehouseSetup_LT.Init();
            BEWarehouseSetup_LT."Primary Key" := '';
            BEWarehouseSetup_LT.Insert();
        end;

        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := true;
        BEWarehouseSetup_LT."Unique Bin Code" := true;
        BEWarehouseSetup_LT."Registering Date Type in Bin C" := BEWarehouseSetup_LT."Registering Date Type in Bin C"::"Last Entry";
        BEWarehouseSetup_LT."Field Length Bin Level 1" := 0;
        BEWarehouseSetup_LT."Field Length Bin Level 2" := 2;
        BEWarehouseSetup_LT."Field Length Bin Level 3" := 2;
        BEWarehouseSetup_LT."Field Length Bin Level 4" := 2;
        BEWarehouseSetup_LT."Field Length Bin Level 5" := 2;
        BEWarehouseSetup_LT."Field Length Bin Level 6" := 0;

        BEWarehouseSetup_LT.Validate("MDE Whse. J. Template", 'AUSGL');
        BEWarehouseSetup_LT.Validate("MDE Whse. J. Batch Name", 'STANDARD');
        BEWarehouseSetup_LT.Modify();

        Message('Einrichtung ScanLogistikSetup fertig.');
    end;

    /// <summary>
    /// 02-NrSerienAnlegen.
    /// </summary>
    procedure "02-NrSerienAnlegen"()
    // var
    //     FashionSetup_LT: Record "Fashion Setup";
    //     NoSeries_LT: Record "No. Series";
    begin
        /*
        ScanlogisticSetup_LT.Get();
        
        //Behälter
        Clear(NoSeries_LT);
        CreateNoSeriesCode(NoSeries_LT,'Behälter','Behälter',true,false);
        CreateNoSeriensLine(NoSeries_LT,'B000001');                                        //7 Stellen laut Basiskonzept
        ScanlogisticSetup_LT."Loading Box Nos." := NoSeries_LT.Code;
        
        //Paletten
        Clear(NoSeries_LT);
        CreateNoSeriesCode(NoSeries_LT,'Palette','Palette',true,false);
        CreateNoSeriensLine(NoSeries_LT,'P00001');                                        //6 Stellen laut Basiskonzept
        ScanlogisticSetup_LT."Palette Nos." := NoSeries_LT.Code;
        
        //Kommissioniergruppen
        FashionSetup_LT.Get();
        Clear(NoSeries_LT);
        CreateNoSeriesCode(NoSeries_LT,'KOM-GRP','Kommiss. Gruppe',true,false);
        CreateNoSeriensLine(NoSeries_LT,'KG000001');
        FashionSetup_LT."Picking Group Nos." := NoSeries_LT.Code;
        
        //Umkartons
        CreateNoSeriesCode(NoSeries_LT,'UMKARTON','Umkartons',true,false);
        CreateNoSeriensLine(NoSeries_LT,'UK00000001');
        ScanlogisticSetup_LT."Covering Box Nos." := NoSeries_LT.Code;
        
        //Pakete (Kundenkartons)
        CreateNoSeriesCode(NoSeries_LT,'KARTON','Karton Versand',true,false);
        CreateNoSeriensLine(NoSeries_LT,'K00000001');
        ScanlogisticSetup_LT."Packages Nos." := NoSeries_LT.Code;
        
        
        //Multiorder Nr. Serie
        CreateNoSeriesCode(NoSeries_LT,'MULTIORDER','Multi Order',true,false);
        CreateNoSeriensLine(NoSeries_LT,'MO0000001');
        ScanlogisticSetup_LT."Multiorder Nos" := NoSeries_LT.Code;
        
        
        ScanlogisticSetup_LT.Modify();
        FashionSetup_LT.Modify();
        
        Message('Nr. Serien angelegt.');
        */

    end;

    /// <summary>
    /// 03-FashionSetupEinrichtung.
    /// </summary>
    procedure "03-FashionSetupEinrichtung"()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Location_LT: Record Location;
    begin
        Zentrallager2WahlHolen(Location_LT);

        FashionSetup_LT.Get();
        //!!FashionSetup_LT.Validate("Advice Location 2.Quality",Location_LT.Code);

        ZentrallagerHolen(Location_LT);
        //FashionSetup_LT.Validate("Central Warehouse Whole Sale",Location_LT.Code);

        //FashionSetup_LT.Modify();

        Message('Einrichtung FashionSetup fertig.');
    end;

    /// <summary>
    /// 04-BenutzerEinrichtung.
    /// </summary>
    procedure "04-BenutzerEinrichtung"()
    // var
    //     UserSetup_LT: Record "User Setup";
    begin
        // if UserSetup_LT.Get('TOP99') then begin
        //!!UserSetup_LT."Super User Whse. Logistic" := true;
        //!!UserSetup_LT."Whse. Pos. & Neg. Adj. allowed" := true;
        //!!UserSetup_LT."Whse. Inventory allowed" := true;
        //!!UserSetup_LT.Modify();
        // end;
    end;

    /// <summary>
    /// 10-LagerplatzartenErrichten.
    /// </summary>
    procedure "10-LagerplatzartenErrichten"()
    var
        BinType_LT: Record "Bin Type";
    begin
        //Lagerplatzart Wareneingang
        BinType_LT.Reset();
        BinType_LT.Init();
        BinType_LT.Code := 'WE';
        BinType_LT.Description := 'Wareneingang';
        BinType_LT.Receive := true;
        if not BinType_LT.Insert() then
            BinType_LT.Modify();

        //Lagerplatzart Warenausgang
        BinType_LT.Reset();
        BinType_LT.Init();
        BinType_LT.Code := 'WA';
        BinType_LT.Description := 'Warenausgang';
        BinType_LT.Ship := true;
        if not BinType_LT.Insert() then
            BinType_LT.Modify();


        //Lagerplatzart Kommissionierung
        BinType_LT.Reset();
        BinType_LT.Init();
        BinType_LT.Code := 'KOM';
        BinType_LT.Description := 'Kommissionierung';
        BinType_LT.Pick := true;
        if not BinType_LT.Insert() then
            BinType_LT.Modify();


        //Lagerplatzart Einlagerung
        BinType_LT.Reset();
        BinType_LT.Init();
        BinType_LT.Code := 'MAN';
        BinType_LT.Description := 'Mannuell';
        if not BinType_LT.Insert() then
            BinType_LT.Modify();

        Message('Errichte Lagerplatzarten fertig.');
    end;

    /// <summary>
    /// 20-LagerklassenErrichten.
    /// </summary>
    procedure "20-LagerklassenErrichten"()
    // var
    //     WarehouseClass_LT: Record "Warehouse Class";
    begin
        exit;
        // FL: Keine Klassen verwenden, da diese beim Buchen geprüft werden .
        //     Artikel -> Produktgruppen haben ebenfalls das Feld Lagerklasse --> Artikel einer Lagerklasse dürfen nur auf ein Stellplatz
        //     der gleichen Lagerklasse eingelagert werden
        // WarehouseClass_LT.Reset();
        // WarehouseClass_LT.Init();
        // WarehouseClass_LT.Code := '001';
        // WarehouseClass_LT.Description := 'Zentrallager';
        // if not WarehouseClass_LT.Insert() then
        //     WarehouseClass_LT.Modify();
    end;

    /// <summary>
    /// 22-Einlagerungsvorschläge.
    /// </summary>
    procedure "22-Einlagerungsvorschläge"()
    var
        PutawayTemplateHeader_LT: Record "Put-away Template Header";
        PutawayTemplateLine_LT: Record "Put-away Template Line";
    begin
        //Einlagerungsvorschlag notwendig für gesteuerte Ein- & Auslagerung
        if not PutawayTemplateHeader_LT.Get('Codello') then begin
            PutawayTemplateHeader_LT.Code := 'Codello';
            PutawayTemplateHeader_LT.Description := 'Codello';
            PutawayTemplateHeader_LT.Insert();

            //1. Chaotisch, jedoch in ein Fach wo der Artikel bereits liegt
            Clear(PutawayTemplateLine_LT);
            PutawayTemplateLine_LT.Init();
            PutawayTemplateLine_LT."Put-away Template Code" := PutawayTemplateHeader_LT.Code;
            PutawayTemplateLine_LT."Line No." := 10000;
            PutawayTemplateLine_LT.Description := 'Chatotisch, gleicher Artikel';
            PutawayTemplateLine_LT."Find Floating Bin" := true;
            PutawayTemplateLine_LT."Find Same Item" := true;
            PutawayTemplateLine_LT.Insert();

            //2. Chaotisch, leeres Fach
            Clear(PutawayTemplateLine_LT);
            PutawayTemplateLine_LT.Init();
            PutawayTemplateLine_LT."Put-away Template Code" := PutawayTemplateHeader_LT.Code;
            PutawayTemplateLine_LT."Line No." := 10000;
            PutawayTemplateLine_LT.Description := 'Chatotisch, leeres Fach';
            PutawayTemplateLine_LT."Find Floating Bin" := true;
            PutawayTemplateLine_LT."Find Empty Bin" := true;
            PutawayTemplateLine_LT.Insert();
        end;
    end;

    /// <summary>
    /// 30-LagerorteErrichten.
    /// </summary>
    procedure "30-LagerorteErrichten"()
    var
        Location_LT: Record Location;
    begin
        //1. ZL - --------------------------------------------------------------------------------------
        Clear(Location_LT);
        if not Location_LT.Get('03') then begin
            Location_LT.Reset();
            Location_LT.Init();
            Location_LT.Code := '03';
            Location_LT.Name := 'Zentrallager Stellplatzgeführt';
            Location_LT.Address := '';
            Location_LT.City := '';
            Location_LT."Post Code" := '';
            Location_LT."Country/Region Code" := 'DE';
            Location_LT."Phone No." := '';
            Location_LT.Insert();
        end;

        //Fashion Felder
        //!!Location_LT.Activ := true;
        Location_LT."BET FN Main Warehouse" := true;
        Location_LT."BET FN Advice Def Target Loc" := '03A';



        //Steuernde Kennzeichen Stellplatz & WE/WA
        if not Location_LT."Bin Mandatory" then
            Location_LT.Validate("Bin Mandatory", true);

        if not Location_LT."Directed Put-away and Pick" then
            Location_LT.Validate(Location_LT."Directed Put-away and Pick", true);

        if not Location_LT."Require Receive" then
            Location_LT.Validate("Require Receive", true);

        if not Location_LT."Require Shipment" then
            Location_LT.Validate("Require Shipment", true);

        Location_LT.Modify();


        //2. ZL - Schwimmende Ware für 03--------------------------------------------------------------------------------------------
        Clear(Location_LT);
        ZentrallagerHolen(Location_LT);
        Location_LT.Code := '03A';
        Location_LT.Name := 'Schwimmende Ware für Lager 03';
        Location_LT.Validate("Bin Mandatory", false);
        Location_LT.Validate(Location_LT."Directed Put-away and Pick", false);
        Location_LT.Validate("Require Receive", true);
        Location_LT.Validate("Require Shipment", false);

        Location_LT."BET FN Advice Def Target Loc" := '03';
        if not Location_LT.Insert(true) then
            Location_LT.Modify();


        //3. Musterlager - Muster--------------------------------------------------------------------------------------------
        Clear(Location_LT);
        ZentrallagerHolen(Location_LT);
        Location_LT.Code := '04';
        Location_LT.Name := 'Musterlager Stellplatzgeführt';
        Location_LT."BET FN Advice Def Target Loc" := '04A';

        //Steuernde Kennzeichen Stellplatz & WE/WA
        if not Location_LT."Bin Mandatory" then
            Location_LT.Validate("Bin Mandatory", true);

        if not Location_LT."Directed Put-away and Pick" then
            Location_LT.Validate(Location_LT."Directed Put-away and Pick", true);

        if not Location_LT."Require Receive" then
            Location_LT.Validate("Require Receive", true);

        if not Location_LT."Require Shipment" then
            Location_LT.Validate("Require Shipment", true);


        if not Location_LT.Insert(true) then
            Location_LT.Modify();

        //---Lagerbuchungsgruppe anlegen------------------
        "30a-Lagerbuchungsgruppenanleg"(Location_LT);



        //4. Musterlager - Schwimmende Ware für ---------------------------------------------------------------------------------
        Clear(Location_LT);
        ZentrallagerHolen(Location_LT);
        Location_LT.Code := '04A';
        Location_LT.Name := 'Schwim. Wa. Musterlag.';
        Location_LT.Validate("Bin Mandatory", false);
        Location_LT.Validate(Location_LT."Directed Put-away and Pick", false);
        Location_LT.Validate("Require Receive", true);
        Location_LT.Validate("Require Shipment", false);
        Location_LT."BET FN Advice Def Target Loc" := '04';
        if not Location_LT.Insert(true) then
            Location_LT.Modify();

        //---Lagerbuchungsgruppe anlegen------------------
        "30a-Lagerbuchungsgruppenanleg"(Location_LT);


        //6. 2. Wahl vom Lieferanten ---------------------------------------------------------------------------------
        Clear(Location_LT);
        ZentrallagerHolen(Location_LT);
        Location_LT.Code := '05';
        Location_LT.Name := '2. Wahl vom Lieferanten';
        Location_LT.Validate("Bin Mandatory", false);
        Location_LT.Validate(Location_LT."Directed Put-away and Pick", false);
        Location_LT.Validate("Require Receive", false);
        Location_LT.Validate("Require Shipment", false);
        Location_LT."BET FN Advice Def Target Loc" := '';
        if not Location_LT.Insert(true) then
            Location_LT.Modify();

        //---Lagerbuchungsgruppe anlegen------------------
        "30a-Lagerbuchungsgruppenanleg"(Location_LT);



        //7. Retourenlager ---------------------------------------------------------------------------------
        Clear(Location_LT);
        ZentrallagerHolen(Location_LT);
        Location_LT.Code := '06';
        Location_LT.Name := 'Retourenlager';
        Location_LT.Validate("Bin Mandatory", false);
        Location_LT.Validate(Location_LT."Directed Put-away and Pick", false);
        Location_LT.Validate("Require Receive", false);
        Location_LT.Validate("Require Shipment", false);
        Location_LT."BET FN Advice Def Target Loc" := '';
        if not Location_LT.Insert(true) then
            Location_LT.Modify();

        //---Lagerbuchungsgruppe anlegen------------------
        "30a-Lagerbuchungsgruppenanleg"(Location_LT);


        Message('Errichte Lagerorte fertig.');
    end;

    /// <summary>
    /// 30a-Lagerbuchungsgruppenanleg.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    procedure "30a-Lagerbuchungsgruppenanleg"(var Location_PT: Record Location)
    var
        InventoryPostingGroup_LT: Record "Inventory Posting Group";
        InventoryPostingSetup_LT: Record "Inventory Posting Setup";
    begin
        //Lagerbuchungsgruppen füllen ---------------------------------------------
        InventoryPostingGroup_LT.Reset();
        if InventoryPostingGroup_LT.FindSet(false) then
            repeat
                Clear(InventoryPostingSetup_LT);
                InventoryPostingSetup_LT.Init();
                InventoryPostingSetup_LT.Validate("Location Code", Location_PT.Code);
                InventoryPostingSetup_LT.Validate("Invt. Posting Group Code", InventoryPostingGroup_LT.Code);
                InventoryPostingSetup_LT.Validate("Inventory Account", '3980');
                if not InventoryPostingSetup_LT.Insert(true) then;   //Achtung: Kein Überschreiben, da manuell weitere Felder gepflegt sein k.
            until InventoryPostingGroup_LT.Next() = 0;
    end;

    /// <summary>
    /// 33-LagermitarbeiterEinrichten.
    /// </summary>
    procedure "33-LagermitarbeiterEinrichten"()
    var
        Location_LT: Record Location;
        WarehouseEmployee_LT: Record "Warehouse Employee";
    begin
        // ZL -------------------
        ZentrallagerHolen(Location_LT);
        if not WarehouseEmployee_LT.Get(UserId(), Location_LT.Code) then begin
            WarehouseEmployee_LT.Init();
            WarehouseEmployee_LT.Validate("User ID", UserId());
            WarehouseEmployee_LT.Validate("Location Code", Location_LT.Code);
            WarehouseEmployee_LT.Validate(Default, true);
            WarehouseEmployee_LT.Insert();
        end;

        // Muster ZL  -------------------
        ZentrallagerMusterHolen(Location_LT);
        if not WarehouseEmployee_LT.Get(UserId(), Location_LT.Code) then begin
            WarehouseEmployee_LT.Init();
            WarehouseEmployee_LT.Validate("User ID", UserId());
            WarehouseEmployee_LT.Validate("Location Code", Location_LT.Code);
            WarehouseEmployee_LT.Validate(Default, false);
            WarehouseEmployee_LT.Insert();
        end;
    end;

    /// <summary>
    /// 40-ZonenFürLagerortErrichten.
    /// </summary>
    procedure "40-ZonenFürLagerortErrichten"()
    var
        Location_LT: Record Location;
    begin
        ///!!!!! Zentrallager   !!!! -------------------------------------------------------------------------------------------------
        ZentrallagerHolen(Location_LT);

        //WE Zone
        Zonenanlegen(Location_LT.Code, 'WE', 'Wareneingangszone', 'WE', '001', 0, false, false, false, false, false, 0);

        //QS Zone
        //!!Zonenanlegen(Location_LT.Code,'QS','Wareneingangszone','WE','001',0,false,false,false,0);

        //Reservezone
        Zonenanlegen(Location_LT.Code, 'RS', 'Reservezone', 'KOM', '001', 100, false, false, false, false, true, 0);

        //Übergabezone Nachschub
        //!!Zonenanlegen(Location_LT.Code,'UB','Übergabezone Nachschub','MAN','001',0,false,false,false,0);

        //Übergabezone Einlagerung
        //!!Zonenanlegen(Location_LT.Code,'EI','Übergabezone Einlagerung','MAN','001',0,false,false,false,0);

        //Kommissionierzone
        Zonenanlegen(Location_LT.Code, 'KM', 'Kommissionierzone', 'KOM', '001', 50, false, true, false, true, false, 0);

        //Warenausgangszone
        Zonenanlegen(Location_LT.Code, 'WA', 'Warenausgangszone', 'WA', '001', 0, false, false, false, false, false, 0);

        //Übergabezone Spezialkunden
        //!!Zonenanlegen(Location_LT.Code,'SK','Übergabezone Spezialkunden','MAN','001',0,false,false,true,0);

        //Kommissionierzone Spezialkunden
        Zonenanlegen(Location_LT.Code, 'KS', 'Kommissionierzone Spezialkdn.', 'KOM', '001', 40, false, false, true, false, false, 0);

        //Ausgleichszone
        Zonenanlegen(Location_LT.Code, 'AG', 'Ausgleichszone', 'MAN', '001', 0, false, false, false, false, false, 0);


        ///!!!!! Zentrallager MUSTER   !!!! ----------------------------------------------------------------------------------
        ZentrallagerMusterHolen(Location_LT);

        //WE Zone
        Zonenanlegen(Location_LT.Code, 'ME', 'Muster Wareneingangszone', 'WE', '001', 0, false, false, false, false, false, 0);

        //Übergabezone Einlagerung
        //!!Zonenanlegen(Location_LT.Code,'ML','Muster Übergabezone Einlag.','MAN','',0,false,false,false,0);

        //Kommissionierzone
        Zonenanlegen(Location_LT.Code, 'MK', 'Muster Kommissionierzone', 'KOM', '001', 0, false, false, false, true, false, 0);

        //Warenausgangszone
        Zonenanlegen(Location_LT.Code, 'MW', 'Muster Warenausgangszone', 'WA', '001', 0, false, false, false, false, false, 0);

        //Ausgleichszone
        Zonenanlegen(Location_LT.Code, 'MA', 'Muster Ausgleichszone', 'MAN', '001', 0, false, false, false, false, false, 0);

        Message('Errichte Zonen fertig.');
    end;

    /// <summary>
    /// Zonenanlegen.
    /// </summary>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="ZoneDescription_P">Text[30].</param>
    /// <param name="BinTypeCode_P">Code[10].</param>
    /// <param name="WarehouseClassCode_P">Code[10].</param>
    /// <param name="ZoneRanking_P">Integer.</param>
    /// <param name="CrossDockBinZone_P">Boolean.</param>
    /// <param name="Fixed_P">Boolean.</param>
    /// <param name="Spezialkunde_P">Boolean.</param>
    /// <param name="Kommissionierzone_P">Boolean.</param>
    /// <param name="Reservezone_P">Boolean.</param>
    /// <param name="MaxAnzahlBehälter_P">Integer.</param>
    procedure Zonenanlegen(LocationCode_P: Code[10]; ZoneCode_P: Code[10]; ZoneDescription_P: Text[30]; BinTypeCode_P: Code[10]; WarehouseClassCode_P: Code[10]; ZoneRanking_P: Integer; CrossDockBinZone_P: Boolean; Fixed_P: Boolean; Spezialkunde_P: Boolean; Kommissionierzone_P: Boolean; Reservezone_P: Boolean; "MaxAnzahlBehälter_P": Integer)
    var
        Zone_LT: Record Zone;
    begin
        Zone_LT.Reset();
        Zone_LT.Init();
        Zone_LT.Validate("Location Code", LocationCode_P);
        Zone_LT.Code := ZoneCode_P;
        Zone_LT.Description := ZoneDescription_P;
        Zone_LT.Validate("Bin Type Code", BinTypeCode_P);
        Zone_LT.Validate("Zone Ranking", ZoneRanking_P);
        Zone_LT.Validate("Cross-Dock Bin Zone", CrossDockBinZone_P);
        Zone_LT.Validate("BET FN Fixed", Fixed_P);
        Zone_LT."BET FN Picking Zone" := Kommissionierzone_P;
        Zone_LT."BET FN Reserve Zone" := Reservezone_P;
        if not Zone_LT.Insert(true) then
            Zone_LT.Modify();
    end;

    /// <summary>
    /// 50-StellplätzeErrichten.
    /// </summary>
    procedure "50-StellplätzeErrichten"()
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Location_LT: Record Location;
        Value2_l: Code[10];
        Value_l: Decimal;
        Ebene_L: Integer;
        Gasse_L: Integer;
        Zeile_L: Integer;
        Ebene2_L: Text[30];
        Gasse2_L: Text[30];
        Zeile2_L: Text[30];
    begin
        BEWarehouseSetup_LT.Get();

        ///!!!!! Zentrallager   !!!! -------------------------------------------------------------------------------------------------
        ZentrallagerHolen(Location_LT);

        //1 - Stellplatz WE Zone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'WE000001', 'WE', false, '', 0);
        StellplatzAnlegen(Location_LT.Code, 'WE000002', 'WE', false, '', 0);    //Für Retouren

        //1 - Stellplatz QS Zone----------------------------
        //!!StellplatzAnlegen(Location_LT.Code,'QS000001');


        //N - Stellplätze Reservezone-----------------------
        for Gasse_L := 1 to 10 do
            for Zeile_L := 1 to 10 do
                for Ebene_L := 1 to 10 do begin

                    Gasse2_L := Format(Gasse_L);
                    Zeile2_L := Format(Zeile_L);
                    Ebene2_L := Format(Ebene_L);

                    while StrLen(Gasse2_L) < BEWarehouseSetup_LT."Field Length Bin Level 2" do Gasse2_L := CopyStr('0' + Gasse2_L, 1, MaxStrLen(Gasse2_L));
                    while StrLen(Zeile2_L) < BEWarehouseSetup_LT."Field Length Bin Level 3" do Zeile2_L := CopyStr('0' + Zeile2_L, 1, MaxStrLen(Zeile2_L));
                    while StrLen(Ebene2_L) < BEWarehouseSetup_LT."Field Length Bin Level 4" do Ebene2_L := CopyStr('0' + Ebene2_L, 1, MaxStrLen(Ebene2_L));

                    Randomize(65);
                    Value_l := Random(3);
                    case Value_l of
                        1:
                            Value2_l := 'A';
                        2:
                            Value2_l := 'B';
                        3:
                            Value2_l := 'C';
                    end;

                    StellplatzAnlegen(Location_LT.Code, CopyStr(StrSubstNo('%1%2%3%4', 'RS', Gasse2_L, Zeile2_L, Ebene2_L), 1, 10), 'RS', true, Value2_l, Value_l);
                end;

        //1 - Stellplatz Übergabezone Nachschub----------------------------
        //!!StellplatzAnlegen(Location_LT.Code,'UB000001');

        //1 - Stellplatz Übergabezone Einlagerung ----------------------------
        //!!StellplatzAnlegen(Location_LT.Code,'EI000001');

        //N - Stellplätze Kommissionierzone-----------------------
        for Gasse_L := 1 to 90 do
            for Zeile_L := 1 to 10 do
                for Ebene_L := 1 to 2 do begin

                    Gasse2_L := Format(Gasse_L);
                    Zeile2_L := Format(Zeile_L);
                    Ebene2_L := Format(Ebene_L);

                    Randomize(65);
                    Value_l := Random(3);
                    case Value_l of
                        1:
                            Value2_l := 'A';
                        2:
                            Value2_l := 'B';
                        3:
                            Value2_l := 'C';
                    end;


                    while StrLen(Gasse2_L) < BEWarehouseSetup_LT."Field Length Bin Level 2" do Gasse2_L := CopyStr('0' + Gasse2_L, 1, MaxStrLen(Gasse2_L));
                    while StrLen(Zeile2_L) < BEWarehouseSetup_LT."Field Length Bin Level 3" do Zeile2_L := CopyStr('0' + Zeile2_L, 1, MaxStrLen(Zeile2_L));
                    while StrLen(Ebene2_L) < BEWarehouseSetup_LT."Field Length Bin Level 4" do Ebene2_L := CopyStr('0' + Ebene2_L, 1, MaxStrLen(Ebene2_L));

                    StellplatzAnlegen(Location_LT.Code, CopyStr(StrSubstNo('%1%2%3%4', 'KM', Gasse2_L, Zeile2_L, Ebene2_L), 1, 10), 'KM', true, Value2_l, Value_l);
                end;


        //1 - Stellplatz Übergabezone Spezialkunden----------------------------
        //!!StellplatzAnlegen(Location_LT.Code,'SK000001');

        //N - Stellplätze Kommissionierzone Spezialkunden-----------------------
        for Gasse_L := 1 to 5 do
            for Zeile_L := 1 to 5 do
                for Ebene_L := 1 to 1 do begin

                    Gasse2_L := Format(Gasse_L);
                    Zeile2_L := Format(Zeile_L);
                    Ebene2_L := Format(Ebene_L);

                    Randomize(65);
                    Value_l := Random(3);
                    case Value_l of
                        1:
                            Value2_l := 'A';
                        2:
                            Value2_l := 'B';
                        3:
                            Value2_l := 'C';
                    end;


                    while StrLen(Gasse2_L) < BEWarehouseSetup_LT."Field Length Bin Level 2" do Gasse2_L := CopyStr('0' + Gasse2_L, 1, MaxStrLen(Gasse2_L));
                    while StrLen(Zeile2_L) < BEWarehouseSetup_LT."Field Length Bin Level 3" do Zeile2_L := CopyStr('0' + Zeile2_L, 1, MaxStrLen(Zeile2_L));
                    while StrLen(Ebene2_L) < BEWarehouseSetup_LT."Field Length Bin Level 4" do Ebene2_L := CopyStr('0' + Ebene2_L, 1, MaxStrLen(Ebene2_L));

                    StellplatzAnlegen(Location_LT.Code, CopyStr(StrSubstNo('%1%2%3%4', 'KS', Gasse2_L, Zeile2_L, Ebene2_L), 1, 10), 'KS', true, Value2_l, Value_l);
                end;


        //1 - Stellplatz Warenausgangszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'WA000001', 'WA', false, '', 0);
        StellplatzAnlegen(Location_LT.Code, 'WA000002', 'WA', false, '', 0);                //Für Retouren

        //1 - Stellplatz Warenausgangszone Spezialkunden
        //!!StellplatzAnlegen(Location_LT.Code,'WS000001');


        //1 - Stellplatz Ausgleichszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'AG000001', 'AG', false, '', 0);



        //!!!!! Stellplätze dem ZL  für WA/WE/Ausgleich zuordnen------------------------------------------------
        ZentrallagerHolen(Location_LT);
        //allg. Standardstellplätze
        Location_LT.Validate("Receipt Bin Code", 'WE000001');
        Location_LT.Validate("Shipment Bin Code", 'WA000001');
        Location_LT.Validate("Adjustment Bin Code", 'AG000001');
        //!!Location_LT.Validate("Cross-Dock Bin Code");
        Location_LT.Validate("BET FN Purchase Ret Bin Code", 'WE000002');
        Location_LT.Validate("BET FN Sales Return Bin Code", 'WA000002');

        Location_LT.Modify();


        ///!!!!! Zentrallager Muster   !!!! ----------------------------------------------------------------------------------------
        ZentrallagerMusterHolen(Location_LT);

        //1 - Stellplatz WE Zone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'ME000001', 'ME', false, '', 0);


        //1 - Stellplatz Übergabezone Einlagerung ----------------------------
        //!!StellplatzAnlegen(Location_LT.Code,'ML000001');

        //N - Stellplätze Kommissionierzone-----------------------
        for Gasse_L := 1 to 10 do
            for Zeile_L := 1 to 10 do
                for Ebene_L := 1 to 2 do begin

                    Gasse2_L := Format(Gasse_L);
                    Zeile2_L := Format(Zeile_L);
                    Ebene2_L := Format(Ebene_L);

                    Randomize(65);
                    Value_l := Random(3);
                    case Value_l of
                        1:
                            Value2_l := 'A';
                        2:
                            Value2_l := 'B';
                        3:
                            Value2_l := 'C';
                    end;


                    while StrLen(Gasse2_L) < BEWarehouseSetup_LT."Field Length Bin Level 2" do Gasse2_L := CopyStr('0' + Gasse2_L, 1, MaxStrLen(Gasse2_L));
                    while StrLen(Zeile2_L) < BEWarehouseSetup_LT."Field Length Bin Level 3" do Zeile2_L := CopyStr('0' + Zeile2_L, 1, MaxStrLen(Zeile2_L));
                    while StrLen(Ebene2_L) < BEWarehouseSetup_LT."Field Length Bin Level 4" do Ebene2_L := CopyStr('0' + Ebene2_L, 1, MaxStrLen(Ebene2_L));

                    StellplatzAnlegen(Location_LT.Code, CopyStr(StrSubstNo('%1%2%3%4', 'MK', Gasse2_L, Zeile2_L, Ebene2_L), 1, 10), 'MK', true, Value2_l, Value_l);
                end;


        //1 - Stellplatz Warenausgangszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'MW000001', 'MW', false, '', 0);

        //1 - Stellplatz Ausgleichszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'MA000001', 'MA', false, '', 0);

        //!!!!! Stellplätze dem ZL  für WA/WE/Ausgleich zuordnen------------------------------------------------
        ZentrallagerMusterHolen(Location_LT);
        //allg. Standardstellplätze
        Location_LT.Validate("Receipt Bin Code", 'ME000001');
        Location_LT.Validate("Shipment Bin Code", 'MW000001');
        Location_LT.Validate("Adjustment Bin Code", 'MA000001');
        //!!Location_LT.Validate("Cross-Dock Bin Code");
        Location_LT.Modify();

        Message('Errichte Stellplätze fertig.');
    end;

    /// <summary>
    /// 51-StellplätzeErrichtenWAWEAU.
    /// </summary>
    procedure "51-StellplätzeErrichtenWAWEAU"()
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Location_LT: Record Location;
    begin
        BEWarehouseSetup_LT.Get();

        ///!!!!! Zentrallager   !!!! -------------------------------------------------------------------------------------------------
        ZentrallagerHolen(Location_LT);

        //1 - Stellplatz WE Zone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'WE000001', 'WE', false, '', 0);

        //1 - Stellplatz Warenausgangszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'WA000001', 'WA', false, '', 0);

        //1 - Stellplatz Ausgleichszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'AG000001', 'AG', false, '', 0);

        //!!!!! Stellplätze dem ZL  für WA/WE/Ausgleich zuordnen------------------------------------------------
        ZentrallagerHolen(Location_LT);
        //allg. Standardstellplätze
        Location_LT.Validate("Receipt Bin Code", 'WE000001');
        Location_LT.Validate("Shipment Bin Code", 'WA000001');
        Location_LT.Validate("Adjustment Bin Code", 'AG000001');
        Location_LT.Validate("BET FN Purchase Ret Bin Code", 'WE000001');
        Location_LT.Validate("BET FN Sales Return Bin Code", 'WA000001');
        Location_LT.Modify();
        //----------------------------------------------------------------------------------------------------------------------------------

        ///!!!!! Zentrallager Muster   !!!! ----------------------------------------------------------------------------------------
        ZentrallagerMusterHolen(Location_LT);

        //1 - Stellplatz WE Zone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'ME000001', 'ME', false, '', 0);

        //1 - Stellplatz Warenausgangszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'MW000001', 'MW', false, '', 0);

        //1 - Stellplatz Ausgleichszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'MA000001', 'MA', false, '', 0);

        //!!!!! Stellplätze dem ZL  für WA/WE/Ausgleich zuordnen------------------------------------------------
        ZentrallagerMusterHolen(Location_LT);
        //allg. Standardstellplätze
        Location_LT.Validate("Receipt Bin Code", 'ME000001');
        Location_LT.Validate("Shipment Bin Code", 'MW000001');
        Location_LT.Validate("Adjustment Bin Code", 'MA000001');
        Location_LT.Validate("BET FN Purchase Ret Bin Code", 'ME000001');
        Location_LT.Validate("BET FN Sales Return Bin Code", 'MA000001');
        Location_LT.Modify();

        //----------------------------------------------------------------------------------------------------------------------------------
        ///!!!!! Zentrallager POSTEN   !!!! ----------------------------------------------------------------------------------
        Location_LT.Get('111P');

        //1 - Stellplatz WE Zone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'PE000001', 'PE', false, '', 0);

        //1 - Stellplatz Warenausgangszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'PW000001', 'PW', false, '', 0);

        //1 - Stellplatz Ausgleichszone----------------------------
        StellplatzAnlegen(Location_LT.Code, 'PA000001', 'PA', false, '', 0);

        //!!!!! Stellplätze dem ZL  für WA/WE/Ausgleich zuordnen------------------------------------------------
        //allg. Standardstellplätze
        Location_LT.Validate("Receipt Bin Code", 'PE000001');
        Location_LT.Validate("Shipment Bin Code", 'PW000001');
        Location_LT.Validate("Adjustment Bin Code", 'PA000001');
        Location_LT.Validate("BET FN Purchase Ret Bin Code", 'PE000001');
        Location_LT.Validate("BET FN Sales Return Bin Code", 'PA000001');
        Location_LT.Modify();


        Message('Errichte Stellplätze fertig.');
    end;

    /// <summary>
    /// StellplatzAnlegen.
    /// </summary>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[10].</param>
    /// <param name="Zone_P">Code[10].</param>
    /// <param name="LoadingBoxNecessary_P">Boolean.</param>
    /// <param name="BinClassification_P">Code[10].</param>
    /// <param name="SeasonType_P">Option.</param>
    procedure StellplatzAnlegen(LocationCode_P: Code[10]; BinCode_P: Code[10]; Zone_P: Code[10]; LoadingBoxNecessary_P: Boolean; BinClassification_P: Code[10]; SeasonType_P: Option)
    var
        Bin_LT: Record Bin;
    begin
        if Bin_LT.Get(LocationCode_P, BinCode_P) then begin
            Bin_LT.Validate("Zone Code", Zone_P);
            Bin_LT.Modify();
        end else begin
            Bin_LT.Reset();
            Bin_LT.Init();
            Bin_LT.Validate("Location Code", LocationCode_P);
            Bin_LT.Validate(Code, BinCode_P);
            Bin_LT.Validate("Zone Code", Zone_P);
            Bin_LT.Insert(true);
        end;
    end;

    /// <summary>
    /// 90-ZonenGruppenVerfügBestand.
    /// </summary>
    procedure "90-ZonenGruppenVerfügBestand"()
    var
        ZoneAssigned_LT: Record "BET FN Zone Assigned";
        ZoneGroup_LT: Record "BET FN Zone Group";
        Bin_LT: Record Bin;
        Location_LT: Record Location;
        Zone_LT: Record Zone;
    begin
        //für Berechnung der Verfügbarkeit Zonengruppen anlegen

        //Zentrallager
        ZoneGroup_LT.Reset();
        if not ZoneGroup_LT.Get('1001V') then begin
            ZoneGroup_LT.Init();
            ZoneGroup_LT.Code := '1001V';
            ZoneGroup_LT.Description := '1001 Verfügbarkeit Bestand';
            ZoneGroup_LT.Insert();
        end;

        Location_LT.Get('1001');
        Bin_LT.Get(Location_LT.Code, Location_LT."Adjustment Bin Code");
        Zone_LT.Reset();
        Zone_LT.SetRange("Location Code", Location_LT.Code);
        Zone_LT.Find('-');
        repeat
            if Zone_LT.Code <> Bin_LT."Zone Code" then
                if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Zone_LT."Location Code", Zone_LT.Code) then begin
                    ZoneAssigned_LT.Init();
                    ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
                    ZoneAssigned_LT."Location Code" := Zone_LT."Location Code";
                    ZoneAssigned_LT."Zone Code" := Zone_LT.Code;
                    ZoneAssigned_LT.Insert();
                end;
        until Zone_LT.Next() = 0;

        Location_LT.Validate("BET FN Available Invt Zn Gr", ZoneGroup_LT.Code);
        Location_LT.Modify();

        //Musterlager
        ZoneGroup_LT.Reset();
        if not ZoneGroup_LT.Get('1006V') then begin
            ZoneGroup_LT.Init();
            ZoneGroup_LT.Code := '1006V';
            ZoneGroup_LT.Description := '1006 Verfügbarkeit Bestand';
            ZoneGroup_LT.Insert();
        end;

        Clear(Location_LT);
        Location_LT.Get('1006');
        Bin_LT.Get(Location_LT.Code, Location_LT."Adjustment Bin Code");
        Zone_LT.Reset();
        Zone_LT.SetRange("Location Code", Location_LT.Code);
        Zone_LT.Find('-');
        repeat
            if Zone_LT.Code <> Bin_LT."Zone Code" then
                if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Zone_LT."Location Code", Zone_LT.Code) then begin
                    ZoneAssigned_LT.Init();
                    ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
                    ZoneAssigned_LT."Location Code" := Zone_LT."Location Code";
                    ZoneAssigned_LT."Zone Code" := Zone_LT.Code;
                    ZoneAssigned_LT.Insert();
                end;
        until Zone_LT.Next() = 0;

        Location_LT.Validate("BET FN Available Invt Zn Gr", ZoneGroup_LT.Code);
        Location_LT.Modify();
    end;

    /// <summary>
    /// 100-ZonenGruppeZuteilung.
    /// </summary>
    procedure "100-ZonenGruppeZuteilung"()
    var
        ZoneAssigned_LT: Record "BET FN Zone Assigned";
        ZoneGroup_LT: Record "BET FN Zone Group";
        Location_LT: Record Location;
    begin
        //Zuteilung Zonengruppen Bestand

        //Zentrallager
        Location_LT.Get('1001');
        ZoneGroup_LT.Reset();
        if not ZoneGroup_LT.Get('1001Z') then begin
            ZoneGroup_LT.Init();
            ZoneGroup_LT.Code := '1001Z';
            ZoneGroup_LT.Description := '1001 Zuteilung';
            ZoneGroup_LT.Insert();
        end;

        if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Location_LT.Code, 'KM') then begin
            ZoneAssigned_LT.Init();
            ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
            ZoneAssigned_LT."Location Code" := Location_LT.Code;
            ZoneAssigned_LT."Zone Code" := 'KM';
            ZoneAssigned_LT.Insert();
        end;

        if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Location_LT.Code, 'RS') then begin
            ZoneAssigned_LT.Init();
            ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
            ZoneAssigned_LT."Location Code" := Location_LT.Code;
            ZoneAssigned_LT."Zone Code" := 'RS';
            ZoneAssigned_LT.Insert();
        end;

        if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Location_LT.Code, 'WA') then begin
            ZoneAssigned_LT.Init();
            ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
            ZoneAssigned_LT."Location Code" := Location_LT.Code;
            ZoneAssigned_LT."Zone Code" := 'WA';
            ZoneAssigned_LT.Insert();
        end;

        Location_LT."BET FN Allocation Zone Group" := '1001Z';
        Location_LT.Modify();

        //Musterlager
        Location_LT.Get('1006');
        ZoneGroup_LT.Reset();
        if not ZoneGroup_LT.Get('1006Z') then begin
            ZoneGroup_LT.Init();
            ZoneGroup_LT.Code := '1006Z';
            ZoneGroup_LT.Description := '1006 Zuteilung';
            ZoneGroup_LT.Insert();
        end;

        if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Location_LT.Code, 'MK') then begin
            ZoneAssigned_LT.Init();
            ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
            ZoneAssigned_LT."Location Code" := Location_LT.Code;
            ZoneAssigned_LT."Zone Code" := 'MK';
            ZoneAssigned_LT.Insert();
        end;

        if not ZoneAssigned_LT.Get(ZoneGroup_LT.Code, Location_LT.Code, 'MW') then begin
            ZoneAssigned_LT.Init();
            ZoneAssigned_LT."Zone Group" := ZoneGroup_LT.Code;
            ZoneAssigned_LT."Location Code" := Location_LT.Code;
            ZoneAssigned_LT."Zone Code" := 'MW';
            ZoneAssigned_LT.Insert();
        end;

        Location_LT."BET FN Allocation Zone Group" := '1006Z';
        Location_LT.Modify();
    end;

    /// <summary>
    /// ZentrallagerHolen.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    procedure ZentrallagerHolen(var Location_PT: Record Location)
    begin
        Location_PT.Get('03');     //ZL Stellplatzgeführt
    end;

    /// <summary>
    /// ZentrallagerMusterHolen.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    procedure ZentrallagerMusterHolen(var Location_PT: Record Location)
    begin
        Location_PT.Get('04');     //ZL Muster
    end;

    /// <summary>
    /// Zentrallager2WahlHolen.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    procedure Zentrallager2WahlHolen(var Location_PT: Record Location)
    begin
        Location_PT.Get('05');    //ZL2. Wahl
    end;

    /// <summary>
    /// ZentrallagerRetourenlagerHolen.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    procedure ZentrallagerRetourenlagerHolen(var Location_PT: Record Location)
    begin
        Location_PT.Get('06');    //ZL Retourenlager
    end;

    /// <summary>
    /// CreateNoSeriesCode.
    /// </summary>
    /// <param name="NoSeries_PT">VAR Record "No. Series".</param>
    /// <param name="NoSeriesCode_P">Code[10].</param>
    /// <param name="Description_P">Text[30].</param>
    /// <param name="DefaultNos_P">Boolean.</param>
    /// <param name="ManualNos_P">Boolean.</param>
    procedure CreateNoSeriesCode(var NoSeries_PT: Record "No. Series"; NoSeriesCode_P: Code[10]; Description_P: Text[30]; DefaultNos_P: Boolean; ManualNos_P: Boolean)
    begin

        if NoSeries_PT.Get(NoSeriesCode_P) then
            exit;

        NoSeries_PT.Init();
        NoSeries_PT.Code := NoSeriesCode_P;
        NoSeries_PT.Description := Description_P;
        NoSeries_PT."Default Nos." := DefaultNos_P;
        NoSeries_PT."Manual Nos." := ManualNos_P;
        NoSeries_PT.Insert(true);
    end;

    /// <summary>
    /// CreateNoSeriensLine.
    /// </summary>
    /// <param name="NoSeries_PT">Record "No. Series".</param>
    /// <param name="StartNo_P">Code[20].</param>
    procedure CreateNoSeriensLine(NoSeries_PT: Record "No. Series"; StartNo_P: Code[20])
    var
        NoSeriesLine_LT: Record "No. Series Line";
    begin
        NoSeriesLine_LT.Reset();
        NoSeriesLine_LT.SetRange("Series Code", NoSeries_PT.Code);
        if not NoSeriesLine_LT.IsEmpty() then
            exit;

        NoSeriesLine_LT.Init();
        NoSeriesLine_LT."Series Code" := NoSeries_PT.Code;
        NoSeriesLine_LT."Line No." := 10000;
        NoSeriesLine_LT."Starting Date" := 20010101D;
        NoSeriesLine_LT."Starting No." := StartNo_P;
        //NoSeriesLine_LT."Ending No." := CopyStr(StartNo_P,1,StrLen(StartNo_P) - 6) + '999999';
        NoSeriesLine_LT."Increment-by No." := 1;
        NoSeriesLine_LT.Insert(true);

        NoSeriesLine_LT.Init();
        NoSeriesLine_LT."Series Code" := NoSeries_PT.Code;
        NoSeriesLine_LT."Line No." := 20000;
        NoSeriesLine_LT."Starting Date" := 20120101D;
        NoSeriesLine_LT."Starting No." := StartNo_P;
        //NoSeriesLine_LT."Ending No." := CopyStr(StartNo_P,1,StrLen(StartNo_P) - 6) + '999999';
        NoSeriesLine_LT."Increment-by No." := 1;
        NoSeriesLine_LT.Insert(true);
    end;
}

