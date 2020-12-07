/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
table 5079393 "BET FN Price List Ln Whl Sale"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna USC 01.03.2018 - #1103 LookUpPageID und DrillDownPageID korrigiert
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 09.12.2018 - Feld 18 Product Group Code im Zuge Upgrade auf BC130 gelöscht, Code angepasst

    Caption = 'Price List Line Whole Sale';
    DrillDownPageID = "BET FN Price Lists Lines";
    LookupPageID = "BET FN Price Lists Lines";

    fields
    {
        field(1; "Price List Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price List Code';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if "Item No." = '' then
                    Init()
                else begin
                    Item_GT.Get("Item No.");
                    Description := Item_GT.Description;
                    "Description 2" := Item_GT."Description 2";
                    Season := Item_GT."BET FN Season";
                    "Gen. Prod. Posting Group" := Item_GT."Gen. Prod. Posting Group";
                    "Item Category Code" := Item_GT."Item Category Code";
                    //"Product Group Code":= Item_GT."Product Group Code";  // beterna CLI 09.12.2018

                    ColoAssi_GT.Reset();
                    ColoAssi_GT.SetRange("Item No.", "Item No.");
                    if ColoAssi_GT.Find('-') and (ColoAssi_GT.Count() = 1) then
                        Validate(Colour, ColoAssi_GT."Colour Code");

                    SizeRunAssi_GT.Reset();
                    SizeRunAssi_GT.SetRange(SizeRunAssi_GT."Item No.", "Item No.");
                    if SizeRunAssi_GT.Find('-') and (SizeRunAssi_GT.Count() = 1) then
                        "Size Run" := SizeRunAssi_GT."Size Run";

                    // Werte von Artikelkarte
                    if Item_GT."Vendor No." <> '' then
                        Validate("Vendor No.", Item_GT."Vendor No.");
                    "Vendor Item No." := Item_GT."Vendor Item No.";
                    Validate("Direct Unit Cost", Item_GT."Last Direct Cost");
                    "Unit Price" := Item_GT."Unit Price";

                    // Alternative Preise holen
                    GetAlternativeSalesPrice();
                    UpdateUnitCost();
                    if PrListHeader_GT.Get("Price List Code") then
                        Validate("Calculation Model", PrListHeader_GT."Calculation Model");

                end;
            end;
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                if ColoAssi_GT.Get("Item No.", Colour) then
                    if ColoAssi_GT."Colour Description" <> '' then
                        "Colour Description" := ColoAssi_GT."Colour Description";
            end;
        }
        field(6; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; "Pos."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Pos.';
        }
        field(9; "Production Calculation"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Production Calculation';
        }
        field(10; "Calculation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Type';
            OptionCaption = 'Compl. Purchase,Purchase Work and Material,Purchase Work';
            OptionMembers = "Compl. Purchase","Purchase Work and Material","Purchase Work";
        }
        field(11; "Order Proposal"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal';
            Editable = false;
        }
        field(12; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(13; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(14; Collection; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection';
        }
        field(15; "Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group';
            TableRelation = "Customer Price Group";
        }
        field(16; "Gen. Prod. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Prod. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Product Posting Group";
        }
        field(17; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(21; "Size 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(22; "Size 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(23; "Size 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(24; "Size 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(25; "Size 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(26; "Size 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(27; "Size 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(28; "Size 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(29; "Size 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(30; "Size 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(31; "Size 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(32; "Size 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(33; "Size 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(34; "Size 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(35; "Size 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(36; "Size 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(37; "Size 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(38; "Size 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(39; "Size 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(40; "Size 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(46; "Cost of Material"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost of Material';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("Cost of Material") then
                    Validate("Direct Unit Cost", "Cost of Material" + "Cost of Work");
            end;
        }
        field(47; "Cost of Work per Minute"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost of Work per minute';

            trigger OnValidate()
            begin
                "Cost of Work" := "Run Time (min)" * "Cost of Work per Minute";
                Validate("Direct Unit Cost", "Cost of Material" + "Cost of Work");
            end;
        }
        field(48; "Run Time (min)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Run Time (min)';

            trigger OnValidate()
            begin
                "Cost of Work" := "Run Time (min)" * "Cost of Work per Minute";
                Validate("Direct Unit Cost", "Cost of Material" + "Cost of Work");
            end;
        }
        field(49; "Cost of Work"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost of Work';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("Cost of Work") then
                    Validate("Direct Unit Cost", "Cost of Material" + "Cost of Work");
            end;
        }
        field(50; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price';
            Description = 'EK-Preis des Händlers';
        }
        field(60; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(80; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;

            trigger OnValidate()
            begin
                if xRec."Currency Code" <> "Currency Code" then
                    Validate("Direct Unit Cost");
            end;
        }
        field(81; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(82; "Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Unit Cost';
            DecimalPlaces = 2 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Start Date" <> 0D then
                    CurrencyDate_G := "Start Date"
                else
                    CurrencyDate_G := WorkDate();


                if "Currency Code" <> '' then
                    "Currency Factor" := CurrExchRate_GT.ExchangeRate(CurrencyDate_G, "Currency Code")
                else
                    "Currency Factor" := 0;

                if "Currency Code" <> '' then
                    "Unit Cost (LCY)" := Round(
                      CurrExchRate_GT.ExchangeAmtFCYToLCY(
                        CurrencyDate_G, "Currency Code",
                        "Direct Unit Cost", "Currency Factor"), 0.00001)
                else
                    "Unit Cost (LCY)" := "Direct Unit Cost";

                if "Exchange Rate (Planned)" = 0 then
                    "Exchange Rate (Planned)" := "Currency Factor";

                Validate("Calculation Model");
            end;
        }
        field(83; "Delivery Time"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Time';
            DateFormula = true;
        }
        field(84; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(100; "Price Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Type';
            OptionCaption = ' ,Sea,Air,FOB';
            OptionMembers = " ",Sea,Air,FOB;
        }
        field(101; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Unit Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost (LCY)';
            Editable = false;
        }
        field(103; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor';
        }
        field(104; "Main Supplier"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Supplier';
        }
        field(107; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(300; "Calculation Model"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Model';
            Description = 'Großhandel Kalkulation';
            TableRelation = "BET FN Calculation Regulation";

            trigger OnValidate()
            begin
                Clear(CalcModel_GT);
                CalcModel_GT.CalcStep1(Rec);
            end;
        }
        field(302; "Exchange Rate (Planned)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exchange Rate (Planned)';
            DecimalPlaces = 1 : 6;
            Description = 'Großhandel Kalkulation';

            trigger OnValidate()
            begin
                Clear(CalcModel_GT);
                CalcModel_GT.CalcStep1(Rec);
            end;
        }
        field(610; "Trader %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Trader %';
            Editable = false;
        }
        field(620; "Insurance %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance %';
            Editable = false;
        }
        field(630; "Foreign Transport %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Foreign Transport %';
            Editable = false;
        }
        field(640; "Duty %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Duty %';
            Editable = false;
        }
        field(650; "Quota (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quota (LCY)';
            Editable = false;
        }
        field(660; "National Transport %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'National Transport %';
            Editable = false;
        }
        field(670; "Finishing (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Finishing (LCY)';
            Editable = false;
        }
        field(680; "Other Costs %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Other Costs %';
            Editable = false;
        }
        field(681; "Other Costs Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Other Costs Description';
            Editable = false;
        }
        field(690; "Plan Profit Wholesalel %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit Wholesalel %';
            Editable = false;
        }
        field(700; "Plan Surcharge Retail %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Surcharge Retail %';
            Editable = false;
        }
        field(710; "Plan Profit Tetail DIS %>"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit Tetail DIS %>';
            Editable = false;
        }
        field(720; "Plan Surcharge Retail DIS %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Surcharge Retail DIS %';
            Editable = false;
        }
        field(721; "Control Profit DIS %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Control Profit DIS %';
            Editable = false;
        }
        field(730; "Plan Profit DIS FOB %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit DIS FOB %';
        }
        field(731; "Plan Profit DIS Non EU %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit DIS Non EU %';
        }
        field(732; "Plan Profit DIS EU %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit DIS EU %';
        }
        field(1010; "Pr. incl. Trader"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. incl. Trader';
            Editable = false;
        }
        field(1020; "Pr. incl. Trader,Insuranc"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. incl. Trader,Insuranc';
            Editable = false;
        }
        field(1030; "Pr. incl. Trader,Insur. (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. incl. Trader,Insur. (LCY)';
            Editable = false;
        }
        field(1040; "Pr.inc.Trad,Ins.,For.Tr.(LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. incl. Trad,Insur.,For.Trans.(LCY)';
            Editable = false;
        }
        field(1050; "Pr.inc.Trd,Ins,ForTr,Duty(LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. incl. Trader,Insur.,Foreign Trans. ,Duty (LCY)';
            Editable = false;
        }
        field(1060; "Pr. in State (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. in State (LCY)';
            Editable = false;
        }
        field(1070; "Pr.inState(LCY)inclNat.Trs."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. in State (LCY) incl. Nat. Trans.';
            Editable = false;
        }
        field(1080; "Pr.inState(LCY)inclNat.Trs.,Fs"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pr. in State (LCY) incl. Nat. Trans.,Finishing';
            Editable = false;
        }
        field(1090; "Landed Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Landed Cost (LCY)';
            Editable = false;
        }
        field(1100; "Calc. Reseller Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. Reseller Unit Price';
            Editable = false;
        }
        field(1110; "RdCalc.ResellerUnitPrice"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Rounded Calc. Reseller Unit Price';
            Editable = false;
        }
        field(1112; "Man. Calc. Reseller Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Man. Calc. Reseller Unit Price';

            trigger OnValidate()
            begin
                if "Man. Calc. Reseller Unit Price" = 0 then
                    "Reseller Unit Price" := "RdCalc.ResellerUnitPrice"
                else
                    "Reseller Unit Price" := "Man. Calc. Reseller Unit Price";

                Clear(CalcModel_GT);
                CalcModel_GT.CalcStep2(Rec);
                Validate("Recalc. Gross Sales Price");
            end;
        }
        field(1120; "Reseller Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Reseller Unit Price';
            Editable = false;
        }
        field(1130; "Calc. Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. Gross Sales Price';
            Editable = false;
        }
        field(1140; "Retail rounded Price (smaller)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail rounded Price (smaller)';
            Editable = false;
        }
        field(1150; "Retail rounded Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail rounded Price';
            Editable = false;
        }
        field(1160; "Retail rounded Price (bigger)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail rounded Price (bigger)';
            Editable = false;
        }
        field(1170; "DIS Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS Retail Price';
            Editable = false;
        }
        field(1180; "DIS Retail/Whole Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS Retail/Whole Sale';
            Editable = false;
        }
        field(1190; "DIS Duty paid"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS Duty paid';
            Editable = false;
        }
        field(1200; "DIS Duty paiDIS Duty paid"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS Duty paiDIS Duty paid';
            Editable = false;
        }
        field(1205; "Price 21"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price 21';
            Editable = false;
        }
        field(1210; "Calc. DIS FOB"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. DIS FOB';
            Editable = false;
        }
        field(1220; "Calc. DIS Non EU"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. DIS Non EU';
            Editable = false;
        }
        field(1230; "Calc. DIS EU"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. DIS EU';
            Editable = false;
        }
        field(1240; "Man. DIS FOB"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Man. DIS FOB';

            trigger OnValidate()
            begin
                if "Man. DIS FOB" = 0 then
                    "DIS FOB" := "Calc. DIS FOB"
                else
                    "DIS FOB" := "Man. DIS FOB";

                Clear(CalcModel_GT);
                CalcModel_GT.CalcStep2(Rec);
            end;
        }
        field(1250; "Man. DIS Non EU"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Man. DIS Non EU';

            trigger OnValidate()
            begin
                if "Man. DIS Non EU" = 0 then
                    "DIS Non EU" := "Calc. DIS Non EU"
                else
                    "DIS Non EU" := "Man. DIS Non EU";

                Clear(CalcModel_GT);
                CalcModel_GT.CalcStep2(Rec);
            end;
        }
        field(1260; "Man. DIS EU"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Man. DIS EU';

            trigger OnValidate()
            begin
                if "Man. DIS EU" = 0 then
                    "DIS EU" := "Calc. DIS EU"
                else
                    "DIS EU" := "Man. DIS EU";

                Clear(CalcModel_GT);
                CalcModel_GT.CalcStep2(Rec);
            end;
        }
        field(1270; "DIS FOB"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS FOB';
            Editable = false;
        }
        field(1290; "DIS Non EU"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS Non EU';
            Editable = false;
        }
        field(1300; "DIS EU"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DIS EU';
            Editable = false;
        }
        field(1310; "Unit Price incl. Duty"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price incl. Duty';
        }
        field(1311; "Unit Price excl. Duty"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price excl. Duty';
        }
        field(2010; "Recalc. Unit Cost (ACY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost (ACY)';
            Editable = false;
        }
        field(2020; "Recalc. Unit Cost incl. Trader"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost incl. Trader';
            Editable = false;
        }
        field(2030; "Recalc.UC incl.Trader,Insur."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost incl. Trader,Insur.';
            Editable = false;
        }
        field(2040; "Recalc.UC incl.Trdr,Insur(LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost incl. Trader,Insur.(LCY)';
            Editable = false;
        }
        field(2050; "Rc.UC incl.Trdr,Insur(LCY)F.Tr"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost incl. Trader,Insur.(LCY),For. Transp.';
            Editable = false;
        }
        field(2060; "Rc.UCinclTrdrInsurLCYF.Tr,Duty"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost incl. Trader,Insur.(LCY),For. Transp.,Duty';
            Editable = false;
        }
        field(2070; "Recalc. Unit Cost in State"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost in State';
            Editable = false;
        }
        field(2080; "Rc.UCinState(LCY),inclNat.Tr."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost in State (LCY), incl Nation. Transport';
            Editable = false;
        }
        field(2090; "Rc.UCinStateLCY,inclNat.Tr.,Fs"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost in State (LCY), incl Nation. Transport,Finish.';
            Editable = false;
        }
        field(2100; "Recalc. Unit Cost in House"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Unit Cost in House';
            Editable = false;
        }
        field(2110; "Recalc. Price 11"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 11';
            Editable = false;
        }
        field(2120; "Recalc. Resellers Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Resellers Unit Cost';
            Editable = false;
        }
        field(2130; "Recalc. Whole Sale Profit %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Whole Sale Profit %';
            Editable = false;
        }
        field(2140; "Recalc. Price 14"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 14';
            Editable = false;
        }
        field(2150; "Recalc. Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Gross Sales Price';

            trigger OnValidate()
            begin
                Clear(CalcModel_GT);
                CalcModel_GT.CalcRetour(Rec);
            end;
        }
        field(2160; "Recalc. Price 16"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 16';
            Editable = false;
        }
        field(2170; "Recalc. Price 17"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 17';
            Editable = false;
        }
        field(2180; "Recalc. Price 18"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 18';
            Editable = false;
        }
        field(2190; "Recalc. DIS Duty paid"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. DIS Duty paid';
            Editable = false;
        }
        field(2200; "Recalc. DIS Duty unpaid"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. DIS Duty unpaid';
            Editable = false;
        }
        field(2210; "Recalc. Price 21"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 21';
            Editable = false;
        }
        field(2220; "Recalc. Price 22"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Price 22';
            Editable = false;
        }
        field(2400; "Recalc. Surcharge 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Surcharge 1';
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(2410; "Recalc. Surcharge 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Surcharge 2';
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(2420; "Recalc. Surcharge 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Surcharge 3';
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(2430; "Recalc. Surcharge 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Surcharge 4';
            Editable = false;
        }
        field(2440; "Recalc. Surcharge 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Surcharge 5';
        }
        field(2450; "Recalc. Surcharge 6"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Recalc. Surcharge 6';
        }
    }

    keys
    {
        key(Key1; "Price List Code", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Price List Code", "Pos.")
        {
        }
        key(Key3; "Price List Code", Season)
        {
        }
        key(Key4; "Price List Code", Description)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Pos." = 0 then begin
            PrListLine_GT.Reset();
            PrListLine_GT.SetCurrentKey(PrListLine_GT."Price List Code", PrListLine_GT."Pos.");
            PrListLine_GT.SetRange(PrListLine_GT."Price List Code", "Price List Code");
            if not PrListLine_GT.Find('+') then
                "Pos." := 1
            else
                "Pos." := PrListLine_GT."Pos." + 1;
        end;
    end;

    trigger OnModify()
    begin
        PrListHeader_GT.Get("Price List Code");
        PrListHeader_GT.TestField(PrListHeader_GT.Status, PrListHeader_GT.Status::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can only delete the record and enter a new.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        ColoAssi_GT: Record "BET FN Colours Assigned";
        Item_GT: Record Item;
        PrListLine_GT: Record "BET FN Price List Ln Whl Sale";
        SizeRunAssi_GT: Record "BET FN Size Runs Assigned";
        SalesPrice_GT: Record "Sales Price";
        PrListHeader_GT: Record "BET FN Price List Whole Sale";
        CurrExchRate_GT: Record "Currency Exchange Rate";
        CalcModel_GT: Record "BET FN Calculation Regulation";
        TempPurchPrice_GT: Record "Purchase Price" temporary;
        PurchPriceCalcMgt_GC: Codeunit "Purch. Price Calc. Mgt.";
        CurrencyDate_G: Date;

    [Scope('OnPrem')]
    procedure GetAlternativeSalesPrice()
    begin
        SalesPrice_GT.Init();
        SalesPrice_GT."Item No." := "Item No.";
        SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"Customer Price Group";
        SalesPrice_GT."Sales Code" := "Price Group";
        SalesPrice_GT."Starting Date" := WorkDate();
        "Unit Price" := SalesPrice_GT."Unit Price";
    end;

    local procedure UpdateUnitCost()
    begin
        PrListHeader_GT.Get("Price List Code");
        TempPurchPrice_GT.Init();
        PurchPriceCalcMgt_GC.FindPurchPrice(
              TempPurchPrice_GT, "Vendor No.",
              "Item No.",
              '',                         // ItemVarcode
              '',                         // Einheit
              '',                         // Währung
              PrListHeader_GT."Start Date",
              true);                      // alle Währungen, Startdatums und Einheiten

        if TempPurchPrice_GT."Direct Unit Cost" <> 0 then begin
            "Direct Unit Cost" := TempPurchPrice_GT."Direct Unit Cost";
            Validate("Currency Code", TempPurchPrice_GT."Currency Code");
        end;
        if "Currency Code" = '' then
            "Exchange Rate (Planned)" := 1;
    end;
}

