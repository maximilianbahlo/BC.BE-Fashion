table 5079403 "Print Matrix Container"
{
    // FN TB 22.05.14 neue Felder "VAT Calculation Type", "Inv. Discount Amount"
    //                neue Funktionen AddQuantity, GetSizeFieldNo, SetSizes, TranslateSizes
    //                Funktionen FillPrintContainerFromT36, CreatePrintContainerLine umgebaut
    // FN TB 26.05.14 Berechnung von Rechnungsrundung und MwSt.-Beträgen in Erstellfunktion von Matrix für Sales Header
    //                Funktion FillPrintContainerFromT38 wie FillPrintContainerFromT36 umgebaut
    //                Funktion FillPrintContainerFromT112 wie FillPrintContainerFromT36 umgebaut
    // FN TB 02.06.14 in Fkt. FillPrintContainerFromT112: Zollpuffer nur bearbeiten, wenn es eine Artikelzeile ist
    // FN TB 10.06.14 Funktionen FillPrintContainerFromT110, FillPrintContainerFromT114 umgebaut
    // FN TB 13.06.14 Feld "Price inc. VAT" in "Amount incl. VAT" umbenannt, "Inv. Discount per Unit" in "Inv. Discount Amount" umbenannt
    //                neue Felder Amount, "Line Amount"
    // FN TB 18.06.14 Funktionen FillPrintContainerFromT7322, FillPrintContainerPickingDoc umgebaut
    // FN TB 24.06.14 neue Funktion FillPrintContainerFromT5079414
    // FN TB 25.06.14 neue Funktionen FillPrintContainerFromT5740, FillPrintContainerFromT5744
    // FN TB 09.07.14 neue Funktion FillPrintContainerFromT5746
    // FN TB 11.07.14 neue Funktion FillPrintContainerFromT6660, Fkt FillPrintContainerFromT124 umgebaut
    // FN TB 15.07.14 neue Funktionen FillPrintContainerFromT7316, FillPrintContainerFromT7318
    // FN TB 22.07.14 Fkt. FillPrintContainerFromT36RetOr umgebaut
    // FN TB 23.07.14 Fkt. FillPrintContainerFromT38RetOr umgebaut
    // FN TB 24.07.14 Entry No. überall in 10000er-Schritten erhöhen um Möglichkeit für spezielle Sortierungen zu schaffen
    // FN TB 17.11.14 in Fkt. FillPrintContainerFromT5740 Zeilen auf "Derived From Line No." = 0 gefiltert
    // FN TB 12.01.15 neuer Parameter Weight in Fkt. CreateLineTariffNo, Aufrufe geändert
    // FN TB 05.02.15 Feld "Colour Description" wurde in einigen Funktionen nicht gefüllt
    // FN SF 26.03.15 new field 70002, eingebunden in alle Funktion
    // FN LT 17.04.15 Description Paketinhaltsliste
    // FN CLI 06.10.15 Fkt. FillPrintContainerFromT5079414, FillPrintContainerFromT5740, FillPrintContainerFromT5744,FillPrintContainerFromT5746 erweitert
    // FN USC 16.10.15 Anpassungen an neues Farbdatenmodell (noch nicht fertig)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 15.03.2018 Ticket #1044: neues Feld 70004 Source Document, Fkt. "FillPrintContainerFromT7322" erweitert
    // beterna ROP 07.06.2018 Ticket #1141: neue Felder 121..140,221..240,Anp.: IC_FillPrintContainerFromT38, FillPrintContainerDeliveryInfo, FillPrintContainerFromT122, GetSizeFieldNo, SetSizes, TranslateSizes
    //                        ,FillPrintContainerFromT38,CreatePrintContainerLine
    // beterna LS  25.06.2018 : Anpassung FillPrintContainerFromT110
    // beterna ROP 28.06.2018 Ticket #1139, Anp. FillPrintContainerFromT36..FillPrintContainerFromT5746, Fields 301..340,Field 500
    // beterna CLI 05.11.2018 #1087 Fields 401..440, Fkt. GetPrintSize, Anp. Fkt. SetSizes

    Caption = 'Print Matrix Container';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Shipment';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Shipment;
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(5; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)';
            OptionMembers = " ","G/L Account",Item,Resource,"Fixed Asset","Charge (Item)";
        }
        field(6; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = Item."No.";
        }
        field(7; Colour; Code[35])
        {
            Caption = 'Colour';
            Description = 'BEDAV USC 16.10.15 Code10 => Code35';
        }
        field(8; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
        }
        field(9; "Date 1"; Date)
        {
            Caption = 'Date 1';
        }
        field(10; Price; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Price';
        }
        field(11; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(13; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(14; "Description 2"; Text[250])
        {
            Caption = 'Description 2';
        }
        field(15; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
        }
        field(16; "Date 2"; Date)
        {
            Caption = 'Date 2';
        }
        field(17; "Order No."; Code[20])
        {
            Caption = 'Order No.';
        }
        field(18; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
        }
        field(19; "Return Receipt No."; Code[20])
        {
            Caption = 'Return Receipt No.';
        }
        field(20; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
        }
        field(21; "Suggested Retail Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Suggested Retail Price';
        }
        field(22; "Amount incl. VAT"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Betrag incl. VAT';
            Description = 'FN TB 13.06.14: Price inc. VAT -> Amount incl. VAT';
        }
        field(23; "Allow Invoice Disc."; Boolean)
        {
            Caption = 'Allow Invoice Disc.';
            InitValue = true;
        }
        field(24; "Lot Code"; Code[10])
        {
            Caption = 'Lotcode';
        }
        field(25; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 0;
        }
        field(26; "VAT Calculation Type"; Option)
        {
            Caption = 'VAT Calculation Type';
            Description = 'FN TB 20.05.14';
            Editable = false;
            OptionCaption = 'Normal VAT,Reverse Charge VAT,Full VAT,Sales Tax';
            OptionMembers = "Normal VAT","Reverse Charge VAT","Full VAT","Sales Tax";
        }
        field(27; "Inv. Discount Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Invoice Discount';
            Description = 'FN TB 20.05.14, 13.06.14 umbenannt';
        }
        field(28; Amount; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount';
        }
        field(29; "Line Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Line Amount';
        }
        field(30; "VAT Identifier"; Code[20])
        {
            Caption = 'VAT Identifier';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
        }
        field(101; "Quantity 1"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 1';
            DecimalPlaces = 0 : 2;
        }
        field(102; "Quantity 2"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 2';
            DecimalPlaces = 0 : 2;
        }
        field(103; "Quantity 3"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 3';
            DecimalPlaces = 0 : 2;
        }
        field(104; "Quantity 4"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 4';
            DecimalPlaces = 0 : 2;
        }
        field(105; "Quantity 5"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 5';
            DecimalPlaces = 0 : 2;
        }
        field(106; "Quantity 6"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 6';
            DecimalPlaces = 0 : 2;
        }
        field(107; "Quantity 7"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 7';
            DecimalPlaces = 0 : 2;
        }
        field(108; "Quantity 8"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 8';
            DecimalPlaces = 0 : 2;
        }
        field(109; "Quantity 9"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 9';
            DecimalPlaces = 0 : 2;
        }
        field(110; "Quantity 10"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 10';
            DecimalPlaces = 0 : 2;
        }
        field(111; "Quantity 11"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 11';
            DecimalPlaces = 0 : 2;
        }
        field(112; "Quantity 12"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 12';
            DecimalPlaces = 0 : 2;
        }
        field(113; "Quantity 13"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 13';
            DecimalPlaces = 0 : 2;
        }
        field(114; "Quantity 14"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 14';
            DecimalPlaces = 0 : 2;
        }
        field(115; "Quantity 15"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 15';
            DecimalPlaces = 0 : 2;
        }
        field(116; "Quantity 16"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 16';
            DecimalPlaces = 0 : 2;
        }
        field(117; "Quantity 17"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 17';
            DecimalPlaces = 0 : 2;
        }
        field(118; "Quantity 18"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 18';
            DecimalPlaces = 0 : 2;
        }
        field(119; "Quantity 19"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 19';
            DecimalPlaces = 0 : 2;
        }
        field(120; "Quantity 20"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 20';
            DecimalPlaces = 0 : 2;
        }
        field(121; "Quantity 21"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 21';
            DecimalPlaces = 0 : 2;
        }
        field(122; "Quantity 22"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 22';
            DecimalPlaces = 0 : 2;
        }
        field(123; "Quantity 23"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 23';
            DecimalPlaces = 0 : 2;
        }
        field(124; "Quantity 24"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 24';
            DecimalPlaces = 0 : 2;
        }
        field(125; "Quantity 25"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 25';
            DecimalPlaces = 0 : 2;
        }
        field(126; "Quantity 26"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 26';
            DecimalPlaces = 0 : 2;
        }
        field(127; "Quantity 27"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 27';
            DecimalPlaces = 0 : 2;
        }
        field(128; "Quantity 28"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 28';
            DecimalPlaces = 0 : 2;
        }
        field(129; "Quantity 29"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 29';
            DecimalPlaces = 0 : 2;
        }
        field(130; "Quantity 30"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 30';
            DecimalPlaces = 0 : 2;
        }
        field(131; "Quantity 31"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 31';
            DecimalPlaces = 0 : 2;
        }
        field(132; "Quantity 32"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 32';
            DecimalPlaces = 0 : 2;
        }
        field(133; "Quantity 33"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 33';
            DecimalPlaces = 0 : 2;
        }
        field(134; "Quantity 34"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 34';
            DecimalPlaces = 0 : 2;
        }
        field(135; "Quantity 35"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 35';
            DecimalPlaces = 0 : 2;
        }
        field(136; "Quantity 36"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 36';
            DecimalPlaces = 0 : 2;
        }
        field(137; "Quantity 37"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 37';
            DecimalPlaces = 0 : 2;
        }
        field(138; "Quantity 38"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 38';
            DecimalPlaces = 0 : 2;
        }
        field(139; "Quantity 39"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 39';
            DecimalPlaces = 0 : 2;
        }
        field(140; "Quantity 40"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity 40';
            DecimalPlaces = 0 : 2;
        }
        field(201; "Size 1"; Code[10])
        {
            Caption = 'Size 1';
        }
        field(202; "Size 2"; Code[10])
        {
            Caption = 'Size 2';
        }
        field(203; "Size 3"; Code[10])
        {
            Caption = 'Size 3';
        }
        field(204; "Size 4"; Code[10])
        {
            Caption = 'Size 4';
        }
        field(205; "Size 5"; Code[10])
        {
            Caption = 'Size 5';
        }
        field(206; "Size 6"; Code[10])
        {
            Caption = 'Size 6';
        }
        field(207; "Size 7"; Code[10])
        {
            Caption = 'Size 7';
        }
        field(208; "Size 8"; Code[10])
        {
            Caption = 'Size 8';
        }
        field(209; "Size 9"; Code[10])
        {
            Caption = 'Size 9';
        }
        field(210; "Size 10"; Code[10])
        {
            Caption = 'Size 10';
        }
        field(211; "Size 11"; Code[10])
        {
            Caption = 'Size 11';
        }
        field(212; "Size 12"; Code[10])
        {
            Caption = 'Size 12';
        }
        field(213; "Size 13"; Code[10])
        {
            Caption = 'Size 13';
        }
        field(214; "Size 14"; Code[10])
        {
            Caption = 'Size 14';
        }
        field(215; "Size 15"; Code[10])
        {
            Caption = 'Size 15';
        }
        field(216; "Size 16"; Code[10])
        {
            Caption = 'Size 16';
        }
        field(217; "Size 17"; Code[10])
        {
            Caption = 'Size 17';
        }
        field(218; "Size 18"; Code[10])
        {
            Caption = 'Size 18';
        }
        field(219; "Size 19"; Code[10])
        {
            Caption = 'Size 19';
        }
        field(220; "Size 20"; Code[10])
        {
            Caption = 'Size 20';
        }
        field(221; "Size 21"; Code[10])
        {
            Caption = 'Size 21';
        }
        field(222; "Size 22"; Code[10])
        {
            Caption = 'Size 22';
        }
        field(223; "Size 23"; Code[10])
        {
            Caption = 'Size 23';
        }
        field(224; "Size 24"; Code[10])
        {
            Caption = 'Size 24';
        }
        field(225; "Size 25"; Code[10])
        {
            Caption = 'Size 25';
        }
        field(226; "Size 26"; Code[10])
        {
            Caption = 'Size 26';
        }
        field(227; "Size 27"; Code[10])
        {
            Caption = 'Size 27';
        }
        field(228; "Size 28"; Code[10])
        {
            Caption = 'Size 28';
        }
        field(229; "Size 29"; Code[10])
        {
            Caption = 'Size 29';
        }
        field(230; "Size 30"; Code[10])
        {
            Caption = 'Size 30';
        }
        field(231; "Size 31"; Code[10])
        {
            Caption = 'Size 31';
        }
        field(232; "Size 32"; Code[10])
        {
            Caption = 'Size 32';
        }
        field(233; "Size 33"; Code[10])
        {
            Caption = 'Size 33';
        }
        field(234; "Size 34"; Code[10])
        {
            Caption = 'Size 34';
        }
        field(235; "Size 35"; Code[10])
        {
            Caption = 'Size 35';
        }
        field(236; "Size 36"; Code[10])
        {
            Caption = 'Size 36';
        }
        field(237; "Size 37"; Code[10])
        {
            Caption = 'Size 37';
        }
        field(238; "Size 38"; Code[10])
        {
            Caption = 'Size 38';
        }
        field(239; "Size 39"; Code[10])
        {
            Caption = 'Size 39';
        }
        field(240; "Size 40"; Code[10])
        {
            Caption = 'Size 40';
        }
        field(301; "Reference Size 1"; Code[10])
        {
            Caption = 'Size 1';
        }
        field(302; "Reference Size 2"; Code[10])
        {
            Caption = 'Size 2';
        }
        field(303; "Reference Size 3"; Code[10])
        {
            Caption = 'Size 3';
        }
        field(304; "Reference Size 4"; Code[10])
        {
            Caption = 'Size 4';
        }
        field(305; "Reference Size 5"; Code[10])
        {
            Caption = 'Size 5';
        }
        field(306; "Reference Size 6"; Code[10])
        {
            Caption = 'Size 6';
        }
        field(307; "Reference Size 7"; Code[10])
        {
            Caption = 'Size 7';
        }
        field(308; "Reference Size 8"; Code[10])
        {
            Caption = 'Size 8';
        }
        field(309; "Reference Size 9"; Code[10])
        {
            Caption = 'Size 9';
        }
        field(310; "Reference Size 10"; Code[10])
        {
            Caption = 'Size 10';
        }
        field(311; "Reference Size 11"; Code[10])
        {
            Caption = 'Size 11';
        }
        field(312; "Reference Size 12"; Code[10])
        {
            Caption = 'Size 12';
        }
        field(313; "Reference Size 13"; Code[10])
        {
            Caption = 'Size 13';
        }
        field(314; "Reference Size 14"; Code[10])
        {
            Caption = 'Size 14';
        }
        field(315; "Reference Size 15"; Code[10])
        {
            Caption = 'Size 15';
        }
        field(316; "Reference Size 16"; Code[10])
        {
            Caption = 'Size 16';
        }
        field(317; "Reference Size 17"; Code[10])
        {
            Caption = 'Size 17';
        }
        field(318; "Reference Size 18"; Code[10])
        {
            Caption = 'Size 18';
        }
        field(319; "Reference Size 19"; Code[10])
        {
            Caption = 'Size 19';
        }
        field(320; "Reference Size 20"; Code[10])
        {
            Caption = 'Size 20';
        }
        field(321; "Reference Size 21"; Code[10])
        {
            Caption = 'Size 21';
        }
        field(322; "Reference Size 22"; Code[10])
        {
            Caption = 'Size 22';
        }
        field(323; "Reference Size 23"; Code[10])
        {
            Caption = 'Size 23';
        }
        field(324; "Reference Size 24"; Code[10])
        {
            Caption = 'Size 24';
        }
        field(325; "Reference Size 25"; Code[10])
        {
            Caption = 'Size 25';
        }
        field(326; "Reference Size 26"; Code[10])
        {
            Caption = 'Size 26';
        }
        field(327; "Reference Size 27"; Code[10])
        {
            Caption = 'Size 27';
        }
        field(328; "Reference Size 28"; Code[10])
        {
            Caption = 'Size 28';
        }
        field(329; "Reference Size 29"; Code[10])
        {
            Caption = 'Size 29';
        }
        field(330; "Reference Size 30"; Code[10])
        {
            Caption = 'Size 30';
        }
        field(331; "Reference Size 31"; Code[10])
        {
            Caption = 'Size 31';
        }
        field(332; "Reference Size 32"; Code[10])
        {
            Caption = 'Size 32';
        }
        field(333; "Reference Size 33"; Code[10])
        {
            Caption = 'Size 33';
        }
        field(334; "Reference Size 34"; Code[10])
        {
            Caption = 'Size 34';
        }
        field(335; "Reference Size 35"; Code[10])
        {
            Caption = 'Size 35';
        }
        field(336; "Reference Size 36"; Code[10])
        {
            Caption = 'Size 36';
        }
        field(337; "Reference Size 37"; Code[10])
        {
            Caption = 'Size 37';
        }
        field(338; "Reference Size 38"; Code[10])
        {
            Caption = 'Size 38';
        }
        field(339; "Reference Size 39"; Code[10])
        {
            Caption = 'Size 39';
        }
        field(340; "Reference Size 40"; Code[10])
        {
            Caption = 'Size 40';
        }
        field(401; "Print Size 1"; Code[10])
        {
            Caption = 'Print Size 1';
            DataClassification = ToBeClassified;
        }
        field(402; "Print Size 2"; Code[10])
        {
            Caption = 'Print Size 2';
            DataClassification = ToBeClassified;
        }
        field(403; "Print Size 3"; Code[10])
        {
            Caption = 'Print Size 3';
            DataClassification = ToBeClassified;
        }
        field(404; "Print Size 4"; Code[10])
        {
            Caption = 'Print Size 4';
            DataClassification = ToBeClassified;
        }
        field(405; "Print Size 5"; Code[10])
        {
            Caption = 'Print Size 5';
            DataClassification = ToBeClassified;
        }
        field(406; "Print Size 6"; Code[10])
        {
            Caption = 'Print Size 6';
            DataClassification = ToBeClassified;
        }
        field(407; "Print Size 7"; Code[10])
        {
            Caption = 'Print Size 7';
            DataClassification = ToBeClassified;
        }
        field(408; "Print Size 8"; Code[10])
        {
            Caption = 'Print Size 8';
            DataClassification = ToBeClassified;
        }
        field(409; "Print Size 9"; Code[10])
        {
            Caption = 'Print Size 9';
            DataClassification = ToBeClassified;
        }
        field(410; "Print Size 10"; Code[10])
        {
            Caption = 'Print Size 10';
            DataClassification = ToBeClassified;
        }
        field(411; "Print Size 11"; Code[10])
        {
            Caption = 'Print Size 11';
            DataClassification = ToBeClassified;
        }
        field(412; "Print Size 12"; Code[10])
        {
            Caption = 'Print Size 12';
            DataClassification = ToBeClassified;
        }
        field(413; "Print Size 13"; Code[10])
        {
            Caption = 'Print Size 13';
            DataClassification = ToBeClassified;
        }
        field(414; "Print Size 14"; Code[10])
        {
            Caption = 'Print Size 14';
            DataClassification = ToBeClassified;
        }
        field(415; "Print Size 15"; Code[10])
        {
            Caption = 'Print Size 15';
            DataClassification = ToBeClassified;
        }
        field(416; "Print Size 16"; Code[10])
        {
            Caption = 'Print Size 16';
            DataClassification = ToBeClassified;
        }
        field(417; "Print Size 17"; Code[10])
        {
            Caption = 'Print Size 17';
            DataClassification = ToBeClassified;
        }
        field(418; "Print Size 18"; Code[10])
        {
            Caption = 'Print Size 18';
            DataClassification = ToBeClassified;
        }
        field(419; "Print Size 19"; Code[10])
        {
            Caption = 'Print Size 19';
            DataClassification = ToBeClassified;
        }
        field(420; "Print Size 20"; Code[10])
        {
            Caption = 'Print Size 20';
            DataClassification = ToBeClassified;
        }
        field(421; "Print Size 21"; Code[10])
        {
            Caption = 'Print Size 21';
            DataClassification = ToBeClassified;
        }
        field(422; "Print Size 22"; Code[10])
        {
            Caption = 'Print Size 22';
            DataClassification = ToBeClassified;
        }
        field(423; "Print Size 23"; Code[10])
        {
            Caption = 'Print Size 23';
            DataClassification = ToBeClassified;
        }
        field(424; "Print Size 24"; Code[10])
        {
            Caption = 'Print Size 24';
            DataClassification = ToBeClassified;
        }
        field(425; "Print Size 25"; Code[10])
        {
            Caption = 'Print Size 25';
            DataClassification = ToBeClassified;
        }
        field(426; "Print Size 26"; Code[10])
        {
            Caption = 'Print Size 26';
            DataClassification = ToBeClassified;
        }
        field(427; "Print Size 27"; Code[10])
        {
            Caption = 'Print Size 27';
            DataClassification = ToBeClassified;
        }
        field(428; "Print Size 28"; Code[10])
        {
            Caption = 'Print Size 28';
            DataClassification = ToBeClassified;
        }
        field(429; "Print Size 29"; Code[10])
        {
            Caption = 'Print Size 29';
            DataClassification = ToBeClassified;
        }
        field(430; "Print Size 30"; Code[10])
        {
            Caption = 'Print Size 30';
            DataClassification = ToBeClassified;
        }
        field(431; "Print Size 31"; Code[10])
        {
            Caption = 'Print Size 31';
            DataClassification = ToBeClassified;
        }
        field(432; "Print Size 32"; Code[10])
        {
            Caption = 'Print Size 32';
            DataClassification = ToBeClassified;
        }
        field(433; "Print Size 33"; Code[10])
        {
            Caption = 'Print Size 33';
            DataClassification = ToBeClassified;
        }
        field(434; "Print Size 34"; Code[10])
        {
            Caption = 'Print Size 34';
            DataClassification = ToBeClassified;
        }
        field(435; "Print Size 35"; Code[10])
        {
            Caption = 'Print Size 35';
            DataClassification = ToBeClassified;
        }
        field(436; "Print Size 36"; Code[10])
        {
            Caption = 'Print Size 36';
            DataClassification = ToBeClassified;
        }
        field(437; "Print Size 37"; Code[10])
        {
            Caption = 'Print Size 37';
            DataClassification = ToBeClassified;
        }
        field(438; "Print Size 38"; Code[10])
        {
            Caption = 'Print Size 38';
            DataClassification = ToBeClassified;
        }
        field(439; "Print Size 39"; Code[10])
        {
            Caption = 'Print Size 39';
            DataClassification = ToBeClassified;
        }
        field(440; "Print Size 40"; Code[10])
        {
            Caption = 'Print Size 40';
            DataClassification = ToBeClassified;
        }
        field(500; "Country/Region Ref.Size Code"; Code[10])
        {
            Caption = 'Country/Region Ref.Size Code';
            NotBlank = true;
            TableRelation = "Country/Region".Code;
        }
        field(1000; "Sum"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sum';
            DecimalPlaces = 0 : 2;
        }
        field(70000; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'BEDAV USC 16.10.15 Text30 => Text50';
            Editable = true;
        }
        field(70002; "No. 2"; Code[20])
        {
            Caption = 'No. 2';
            TableRelation = Item."No.";
        }
        field(70003; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 16.10.15';
            Editable = false;
            TableRelation = "Statistic Colour";
        }
        field(70004; "Source Document"; Option)
        {
            Caption = 'Source Document';
            Description = 'FN CLI 15.03.18';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer,,,,,,,,Service Order';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer",,,,,,,,"Service Order";
        }
        field(70005; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            DataClassification = ToBeClassified;
            TableRelation = Object.ID WHERE(Type = CONST(Table));
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        IsCalledFromWhsShip_G: Boolean;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT36(SalesHeader_PT: Record "Sales Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT36_FN(
                                               SalesHeader_PT
                                              , PrintMatrixContainer_PT
                                              , PrintMatrixContainerEntry_PT
                                              , QuantityType_P
                                              , PrintAllSizes_P
                                              , CompressSizes_P
                                              , PrintReferenceSize_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT36RetOr(SalesHeader_PT: Record "Sales Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT36RetOr_FN(
                                                     SalesHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , PrintAllSizes_P
                                                    , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT110(SalesShipmentHeader_PT: Record "Sales Shipment Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT110_FN(
                                                   SalesShipmentHeader_PT
                                                  , PrintMatrixContainer_PT
                                                  , PrintMatrixContainerEntry_PT
                                                  , PrintAllSizes_P
                                                  , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT112(SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; var TariffnoBuffer_PT: Record "Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT112_FN(
                                                 SalesInvoiceHeader_PT
                                                , PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , TariffnoBuffer_PT
                                                , PrintAllSizes_P
                                                , CompressSizes_P
                                                , PrintReferenceSize_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT114(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; var TariffnoBuffer_PT: Record "Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT114_FN(
                                                   SalesCrMemoHeader_PT
                                                  , PrintMatrixContainer_PT
                                                  , PrintMatrixContainerEntry_PT
                                                  , TariffnoBuffer_PT
                                                  , PrintAllSizes_P
                                                  , CompressSizes_P
                                                  , PrintReferenceSize_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT6660(ReturnReceiptHeader_PT: Record "Return Receipt Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT6660_FN(
                                                     ReturnReceiptHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , PrintAllSizes_P
                                                    , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerDeliveryInfo(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerDeliveryInfo_FN(
                                                         WhsShipHeader_PT
                                                        , PrintMatrixContainer_PT
                                                        , PrintMatrixContainerEntry_PT
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerPickingDoc(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerPickingDoc_FN(
                                                      WhsShipHeader_PT
                                                      , PrintMatrixContainer_PT
                                                      , PrintMatrixContainerEntry_PT
                                                      , PrintAllSizes_P
                                                      , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT7322(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_G: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT7322_FN(
                                                    PostedWhseShipmentHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , PrintAllSizes_P
                                                    , CompressSizes_P
                                                    , PrintReferenceSize_G
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT7316(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT7316_FN(
                                                  WarehouseReceiptHeader_PT
                                                  , PrintMatrixContainer_PT
                                                  , PrintMatrixContainerEntry_PT
                                                  , PrintAllSizes_P
                                                  , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT7318(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT7318_FN(
                                                PostedWhseReceiptHeader_PT
                                                , PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintAllSizes_P
                                                , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT38(PurchaseHeader_PT: Record "Purchase Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18 Erweiterung Parameter (CompressSizes_P,PrintReferenceSize_P) / Auslagerung
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT38_FN(
                                                   PurchaseHeader_PT
                                                  , PrintMatrixContainer_PT
                                                  , PrintMatrixContainerEntry_PT
                                                  , QuantityType_P
                                                  , PrintAllSizes_P
                                                  , CompressSizes_P
                                                  , PrintReferenceSize_P
        );
        // ...FN ROP 28.06.18
    end;

    [Scope('OnPrem')]
    procedure IC_FillPrintContainerFromT38(PurchaseHeader_PT: Record "Purchase Header"; CompanyName_P: Text[30]; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; QuantityType_P: Option Quantity,"Outstanding Quantity")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.IC_FillPrintContainerFromT38_FN(
                                                    PurchaseHeader_PT
                                                    , CompanyName_P
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , QuantityType_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT38RetOr(PurchaseHeader_PT: Record "Purchase Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT38RetOr_FN(
                                                        PurchaseHeader_PT
                                                        , PrintMatrixContainer_PT
                                                        , PrintMatrixContainerEntry_PT
                                                        , PrintAllSizes_P
                                                        , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT122(PurchaseInvoiceHeader_PT: Record "Purch. Inv. Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT122_FN(
                                                    PurchaseInvoiceHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT124(PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT124_FN(
                                                  PurchCrMemoHdr_PT
                                                  , PrintMatrixContainer_PT
                                                  , PrintMatrixContainerEntry_PT
                                                  , PrintAllSizes_P
                                                  , CompressSizes_P
                                                  , PrintReferenceSize_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT6650(ReturnShipmentHeader_PT: Record "Return Shipment Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT6650_FN(
                                                    ReturnShipmentHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , PrintAllSizes_P
                                                    , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5079414(PackageHeader_PT: Record "Package Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT5079414_FN(
                                                        PackageHeader_PT
                                                        , PrintMatrixContainer_PT
                                                        , PrintMatrixContainerEntry_PT
                                                        , PrintAllSizes_P
                                                        , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5740(TransferHeader_PT: Record "Transfer Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT5740_FN(
                                                    TransferHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , PrintAllSizes_P
                                                    , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5744(TransferShipmentHeader_PT: Record "Transfer Shipment Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT5744_FN(
                                                      TransferShipmentHeader_PT
                                                      , PrintMatrixContainer_PT
                                                      , PrintMatrixContainerEntry_PT
                                                      , PrintAllSizes_P
                                                      , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5746(TransferReceiptHeader_PT: Record "Transfer Receipt Header"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.FillPrintContainerFromT5746_FN(
                                                    TransferReceiptHeader_PT
                                                    , PrintMatrixContainer_PT
                                                    , PrintMatrixContainerEntry_PT
                                                    , PrintAllSizes_P
                                                    , CompressSizes_P
        );
    end;

    [Scope('OnPrem')]
    procedure CreatePrintContainerLine(var PrintMatrixContainer_PT: Record "Print Matrix Container"; EntryNo_P: Integer; PrintMatrixContainerBuffer_PT: Record "Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintReferenceSize_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.CreatePrintContainerLine_FN(
                                                   PrintMatrixContainer_PT
                                                  , EntryNo_P
                                                  , PrintMatrixContainerBuffer_PT
                                                  , PrintAllSizes_P
                                                  , CompressSizes_P
                                                  , QuantityType_P
                                                  , PrintReferenceSize_P
        );
    end;

    [Scope('OnPrem')]
    procedure CreatePrintContainerEntryLine(PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry"; DocumentType_P: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; DocumentNo_P: Code[20]; DocumentLineNo_P: Integer)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.CreatePrintContainerEntryLine_FN(
                                                  PrintMatrixContainer_PT
                                                  , PrintMatrixContainerEntry_PT
                                                  , DocumentType_P
                                                  , DocumentNo_P
                                                  , DocumentLineNo_P
        );
    end;

    [Scope('OnPrem')]
    procedure GetNo2ColourSizeRunText(Itemno_P: Code[20]) Result_R: Text[100]
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetNo2ColourSizeRunText_FN(
                                                Itemno_P
                                                , Result_R);
        exit(Result_R);
    end;

    [Scope('OnPrem')]
    procedure GetExtSalesCommentLine(var SalesCommentLine_PT: Record "Sales Comment Line"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetExtSalesCommentLine_FN(
                                                SalesCommentLine_PT
                                                , PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , IsCalledFromWhsShip_G
        );
    end;

    [Scope('OnPrem')]
    procedure SetIsCalledFromWhsShip(IsCalledFromWhsShip_P: Boolean)
    begin

        IsCalledFromWhsShip_G := IsCalledFromWhsShip_P;
    end;

    [Scope('OnPrem')]
    procedure CreateLineTariffNo(DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Quantity_P: Decimal; Amount_P: Decimal; Weight_P: Decimal; var TariffNoBuffer_PT: Record "Print Matrix Container")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.CreateLineTariffNo_FN(
                                            DocumentNo_P
                                            , ItemNo_P
                                            , Quantity_P
                                            , Amount_P
                                            , Weight_P
                                            , TariffNoBuffer_PT
        );
    end;

    [Scope('OnPrem')]
    procedure GetSalesCommentLine(var SalesCommentLine_PT: Record "Sales Comment Line"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetSalesCommentLine_FN(
                                              SalesCommentLine_PT
                                              , PrintMatrixContainer_PT
                                              , PrintMatrixContainerEntry_PT
        );
    end;

    local procedure AddQuantity(var PrintMatrixContainer_PT: Record "Print Matrix Container"; Size_P: Code[10]; Quantity_P: Decimal)
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        SizeNo_L: Integer;
        DecimalBuffer_L: Decimal;
    begin
        // FN TB 22.05.14 ...
        RecRef_LTR.GetTable(PrintMatrixContainer_PT);

        SizeNo_L := GetSizeFieldNo(PrintMatrixContainer_PT, Size_P);

        DecimalBuffer_L := 0;

        //FN ROP 14.06.18...
        if SizeNo_L = 0 then
            exit;

        Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Quantity 1") - 1) + SizeNo_L)));
        FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Quantity 1") - 1) + SizeNo_L);
        //statt:
        //EVALUATE(DecimalBuffer_L,FORMAT(RecRef_LTR.FIELD(100 + SizeNo_L)));
        //FieldRef_LFR := RecRef_LTR.FIELD(100 + SizeNo_L);
        // ...FN ROP 14.06.18


        FieldRef_LFR.Value(DecimalBuffer_L + Quantity_P);

        // Summe
        DecimalBuffer_L := 0;
        Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(1000)));
        FieldRef_LFR := RecRef_LTR.Field(1000);
        FieldRef_LFR.Value(DecimalBuffer_L + Quantity_P);

        RecRef_LTR.SetTable(PrintMatrixContainer_PT);
        // ... FN TB 22.05.14
    end;

    local procedure GetSizeFieldNo(PrintMatrixContainer_PT: Record "Print Matrix Container"; Size_P: Code[10]): Integer
    var
        RecRef_LTR: RecordRef;
        LoopCounter_L: Integer;
        SizeBuffer_L: Code[10];
        SizeCount_L: Integer;
    begin
        // FN TB 22.05.14 ...
        RecRef_LTR.GetTable(PrintMatrixContainer_PT);

        for LoopCounter_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 1") to
                            //FN ROP 07.06.18...
                            PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40")
        //statt:PrintMatrixContainer_PT.FIELDNO(PrintMatrixContainer_PT."Size 20")
        // ...FN ROP 07.06.18
        do begin
            SizeCount_L := SizeCount_L + 1;
            SizeBuffer_L := '';
            SizeBuffer_L := Format(RecRef_LTR.Field(LoopCounter_L));
            if SizeBuffer_L = Size_P then
                exit(SizeCount_L);
        end;
        // ... FN TB 22.05.14
    end;

    local procedure SetSizes(var PrintMatrixContainer_PT: Record "Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; QuantityType_P: Option Quantity,"Outstanding Quantity")
    var
        SizesAssigned_LT: Record "Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldCounter_L: Integer;
        InsertSize_L: Boolean;
    begin

        // FN TB 22.05.14 ...
        if not (PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item) then
            exit;

        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", PrintMatrixContainer_PT."Size Run");
        if SizesAssigned_LT.FindSet() then begin
            RecRef_LTR.GetTable(PrintMatrixContainer_PT);
            repeat
                if not PrintAllSizes_P then begin
                    ItemVariant_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    ItemVariant_LT.SetRange("Size Run", PrintMatrixContainer_PT."Size Run");
                    ItemVariant_LT.SetRange(Size, SizesAssigned_LT.Size);

                    //FN ROP 15.06.18...
                    if CompressSizes_P then
                        InsertSize_L := CheckSourceTblForInsertItemVariant(PrintMatrixContainer_PT, PrintAllSizes_P, CompressSizes_P, QuantityType_P, SizesAssigned_LT.Size)
                    else
                        // ...FN ROP 15.06.18
                        InsertSize_L := not ItemVariant_LT.IsEmpty();
                    //FN ROP 15.06.18
                end else
                    InsertSize_L := true;

                if InsertSize_L then begin
                    FieldCounter_L := FieldCounter_L + 1;

                    //FN ROP 14.06.18...
                    FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Size 1") - 1) + FieldCounter_L);
                    //statt:FieldRef_LFR := RecRef_LTR.FIELD(200 + FieldCounter_L);
                    // ...FN ROP 14.06.18

                    FieldRef_LFR.Value(SizesAssigned_LT.Size);

                    // beterna CLI 05.11.2018 #1087...
                    FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Print Size 1") - 1) + FieldCounter_L);
                    FieldRef_LFR.Value(GetPrintSize(PrintMatrixContainer_PT."Size Run", SizesAssigned_LT.Size));
                    // ...beterna CLI 05.11.2018

                end;
            //FN ROP 07.06.18...
            until (SizesAssigned_LT.Next() = 0) or (FieldCounter_L = 40);
            //statt:UNTIL (SizesAssigned_LT.Next() = 0) OR (FieldCounter_L = 20);
            // ...FN ROP 07.06.18

            RecRef_LTR.SetTable(PrintMatrixContainer_PT);
        end;
        // ... FN TB 22.05.14
    end;

    [Scope('OnPrem')]
    procedure TranslateSizes(var PrintMatrixContainer_PT: Record "Print Matrix Container"; Language_P: Code[10])
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.TranslateSizes_FN(PrintMatrixContainer_PT, Language_P);
    end;

    local procedure InsertQuanitiy(QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintMatrixContainer_PT: Record "Print Matrix Container"; TempPurchaseLine_PTT: Record "Purchase Line" temporary; var QuantityBuffer_P: Decimal)
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.InsertQuanitiy_FN(QuantityType_P, PrintMatrixContainer_PT, TempPurchaseLine_PTT, QuantityBuffer_P);
    end;

    local procedure CheckSourceTblForInsertItemVariant(var PrintMatrixContainer_PT: Record "Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; QuantityType_P: Option Quantity,"Outstanding Quantity"; Size_P: Code[10]): Boolean
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.CheckSourceTblForInsertItemVariant_FN(PrintMatrixContainer_PT, PrintAllSizes_P, CompressSizes_P, QuantityType_P, Size_P);
    end;

    [Scope('OnPrem')]
    procedure GetPrintSize(SizeRunCode_P: Code[10]; Size_P: Code[10]): Code[10]
    var
        SizesAssigned_LT: Record "Sizes Assigned";
    begin
        // Aufruf zum Befüllen des Print Matrix Containers
        Clear(SizesAssigned_LT);
        if SizesAssigned_LT.Get(SizeRunCode_P, Size_P) then
            exit(SizesAssigned_LT."Print Size")
        else
            exit(Size_P);
    end;

    [Scope('OnPrem')]
    procedure GetCrossRefSalesOrder(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetCrossRefSalesOrder_FN(ItemCrossReference_PT, PrintMatrixContainer_PT, PrintMatrixContainerEntry_PT);
    end;

    [Scope('OnPrem')]
    procedure GetCrossRefSalesInvoice(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetCrossRefSalesInvoice_FN(ItemCrossReference_PT, PrintMatrixContainer_PT, PrintMatrixContainerEntry_PT);
    end;

    [Scope('OnPrem')]
    procedure GetCrossRefSalesCrMemo(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetCrossRefSalesCrMemo_FN(ItemCrossReference_PT, PrintMatrixContainer_PT, PrintMatrixContainerEntry_PT);
    end;

    [Scope('OnPrem')]
    procedure GetCrossRefPostedWhseShip(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "Print Matrix Container Entry")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetCrossRefPostedWhseShip_FN(ItemCrossReference_PT, PrintMatrixContainer_PT, PrintMatrixContainerEntry_PT);
    end;

    [Scope('OnPrem')]
    procedure GetCustItemVarUOMCrossRef(CustomerNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; UOM_P: Code[10]; var ItemCrossReference_PT: Record "Item Cross Reference")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.GetCustItemVarUOMCrossRef_FN(CustomerNo_P, ItemNo_P, VariantCode_P, UOM_P, ItemCrossReference_PT);
    end;

    [Scope('OnPrem')]
    procedure PutCrossRef(ItemCrossReference_PT: Record "Item Cross Reference"; var ItemCrossReference_RPT: Record "Item Cross Reference")
    var
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
    begin
        //FN ROP 28.06.18...
        Clear(MatrixMgt_LC);
        MatrixMgt_LC.PutCrossRef_FN(ItemCrossReference_PT, ItemCrossReference_RPT);
    end;
}

