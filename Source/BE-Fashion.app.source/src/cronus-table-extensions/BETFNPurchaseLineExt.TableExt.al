/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232571 "BET FN Purchase Line Ext" extends "Purchase Line"
{
    // 
    // Fashion [edi],[intercompany],KBS,[consignment],[commission],TB
    // 
    // BEDAV USC 05.02.14 TableData Purch. Rcpt. Line=rm
    // BEDAV FL 26.09.14 Brutto VK-Preis (MW) aus der VK-Preistabelle über die "Lagerort Preisgruppe" am Lagerort
    // BEDAV SF 26.03.15 new fields 5079393..5079394
    // BEDAV MTH 30.06.15 Anp. VerifyFashionAttributes_FN - wenn bsbw. unbekannte Größe eingtragen, dann Fehler, wenn unbekannte Varianten nicht erlaubt
    // BEDAV TK 09.07.2015 Ticket 470 Fehler im Lot Handling löschen eines Lots geht nicht.
    // BEDAV CLI 07.08.15 Fkt. CheckItemVariantExists_FN erweitert --> Prüfung Fashion Setup "Einkauf nur erlaubte Varianten"
    // BEDAV CLI 10.08.15 - neue Felder      5079395      Vendor Colour                Kreditor Farbe                Code 35
    //                                       5079396      Vendor colour Description    Kred. Farbe Beschreibung      Text
    // BEDAV CLI 14.08.15 - Size OnValidate und OnLookup => Trigger erweitert
    // BEDAV CLI 19.08.15 - ColourLookUp => Trigger erweitert
    // BEDAV TK 21.08.2015 Ticket 45
    // BEDAV TK 18.09.2015 Ticket 510
    // BEDAV CLI 21.09.15 Prüfung auf Kennzeichen "Use Vendor Colours"
    // BEDAV CLI 30.09.15 - Fkt. GetHouseColour_FN -> einfügen von Kreditorenfarben in Kreditorenfarbtabelle entfernt
    //                    - Feld 5079215 "Colour" -> ValidateTableRelation=No, TestTableRelation=No
    //                    - Feld 5079395 "Vendor Colour" -> ValidateTableRelation=No, TestTableRelation=No
    // BEDAV USC 15.10.15 + 06.11.15 Anpassungen an neues Farbdatenmodell
    // BEDAV THK 14.12.15 - Farbbeschreibung bei Variantenvalidierung übernehmen
    // BEDAV CLI 07.01.16 Anpassung Size-OnLookup
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // BEDAV CZ 24.02.16 Frachtkostenzeile bei Freigabe aus CU 415 erstellen, falls in T38 Frachtkosten angegegeben wurden
    // BEDAV CZ 14.03.16 Quantity in Cr. Memo füllen + zurücksetzen
    // BEDAV TK 05.04.2016 Ticket 573 Aktualisierung des Lagerortes führt zu Fehler...
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell
    // BEDAV TK 15.04.2016 Ticket 664 nach Artikelwechsel stehen alte Farben auf der Zeile
    // BEDAV FD 29.04.16 CheckItemVariantExists_FN Colour_P Code10 -> Code35
    // BEDAV USC 01.06.16 Colour Description Text 30 => Text 50
    // BEDAV SF 26.07.16 #727Vendor Order No. von 20 --> 35
    // BEDAV MTH 08.08.16 #696 Validieren "Variant Code" in EAN-Code - OnValidate()
    // BEDAV DAN 19.10.16 #770 eigene lokale Currency Variable statt überschreiben der Belegwährungsvariable (analog Standard)
    // BEDAV DAN 21.10.16 #749 Verhinderung Rekursion durch Anpassung im NAV-Standard
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    //                   #745 "Amount (LCY)" leeren bei Menge 0
    // BEDAV TJ 08.02.17 new field 5232608
    // BEDAV TJ 13.02.17 Anp. Location Code-OnValidate
    // beterna USC 20.04.2017 VALIDATE im LOOKUP vom Feld Size (#894)
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna DAN 15.11.17 Kreditorfarbe
    // beterna DAN 20.11.17 Artikelfindung über Beschreibung nur bei leerer Kreditorartikelnr.
    // beterna TK  23.11.2017 Performance SumIndexFiled "Outstanding Quantity" bei Schlüssel
    //                                    "Document No.,Type,No.,Variant Code,Location Code,Expected Receipt Date,Direct Unit Cost,Line Discount %,Lot Code"
    //                        ergänzt
    // beterna MTH 15.02.17 - Farbbeschreibung von Statistikfarbe
    //                      - Berechnung Artikelpreise auch wenn Nr. noch nicht vorhanden - Anlegen von Artikeln auf Bestellzeile
    //                      - div. Anpassungen Kreditorenfarben
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna SFI 06.07.18 #1101 Permission ergänzt TableData Return Shipment Line=rm
    // beterna FD 19.07.18  #1176 Lotmengen validieren
    // beterna MTH 25.07.18 KBS - Felder 5407830..5407833
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna CLI 02.11.2018 #1117 check if item creation from description is allowed
    // beterna CLI 07.12.2018 Upgrade auf BC 130 CU1
    // beterna SKe 09.04.2019 - Felder 5407706..5407709 EDI Konsignation gelöscht (EPIC #12679).
    // beterna CLI 06.08.2019 - Code-Isolierung: - FN-Funktionen in COD5079403 "Purchase Line Functions" ausgelagert, Funktionsaufrufe angepasst
    //                                           - nicht verwendete FN-Funktionen gelöscht:
    //                                                     - CheckChangeOK_FN
    //                                                     - RoundedPrice_FN
    //                                                     - UpdateDirectOrders_FN
    //                                                     - GetAttachedItemLine_FN
    //                                                     - SetSkipIdentNoCorrection_FN
    //                                                     - SetChgIdentNoAnyway_FN
    //                                                     - GetUnitCostSK_FN
    //                                                     - UpdateDirectOrderNot_FN
    // beterna CLI 07.08.2019 - Code-Isolierung: - FN-Funktionen in COD5079403 "Purchase Line Functions" ausgelagert, Funktionsaufrufe angepasst
    //                                           - nicht verwendete FN-Funktionen gelöscht:
    //                                                     - SetIsCalledByICUpdate_FN
    // beterna CLI 08.08.2019 - Code-Isolierung: - nicht verwendete FN-Funktionen gelöscht:
    //                                                     - StopCreateVariants_FN
    //                                                     - NonPriceActualization_FN
    //                                                     - WareHouseAllowOvership_FN
    // beterna CLI 09.08.2019 - Code-Isolierung: - FN-Funktionen in COD5079403 "Purchase Line Functions" ausgelagert, Funktionsaufrufe angepasst
    //                                           - nicht verwendete FN-Funktionen gelöscht:
    //                                                     - WareHouseAllowChangeQty_FN
    //                                                     - SetCallFromWhsReceipt_FN
    //                                                     - SetNoCommCreation_FN
    //                                                     - DontOpenItemChargePage_FN
    //                                                     - SetCalledFromDelete_FN
    // beterna CLI 12.08.2019 - Merge BC140RTM auf BC140CU2
    // beterna CLI 13.08.2019 - Fkt. UpdateDirectOrders_FN und UpdateDirectOrdersNot_FN wieder eingespielt

    fields
    {
        field(5079202; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                ItemCat_LT: Record "Item Category";
                Item_LT: Record Item;
            begin
                if (Type = Type::Item) then
                    if ("No." <> '') then begin
                        // beterna CLI 07.12.18...
                        // GetItem();
                        // TestField("Ident Numbers Type",Item."Ident Numbers Type");
                        GetItem_BETFN(Item_LT, "No.");
                        TestField("BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
                        // ...beterna CLI 07.12.18
                    end else
                        if "Item Category Code" <> '' then begin
                            ItemCat_LT.Get("Item Category Code");
                            TestField("BET FN Identification Nos Type", ItemCat_LT."BET FN Def Ident No Type");
                        end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if (Type = CONST(Item),
                                "No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."))
            else
            if (Type = CONST(Item),
                                         "No." = FILTER(= '')) "BET FN Size Runs Total";

            trigger OnValidate()
            var
                PurchaseHeader_LT: Record "Purchase Header";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                xVarCode_L: Code[10];
            begin
                if (xRec."BET FN Size Run" <> "BET FN Size Run") and ("BET FN Size Run" <> '') then
                    TestField("BET FN Size", '');

                xVarCode_L := "Variant Code";
                GetPurchHeader_BETFN(PurchaseHeader_LT, Rec);
                PurchaseLineFunctions_LC.VerifyFashionAttributes_FN(Rec, PurchaseHeader_LT, FieldNo("BET FN Size Run"));
                if xVarCode_L <> "Variant Code" then
                    UpdateDirectUnitCost(FieldNo("BET FN Size Run"));
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));

            trigger OnLookup()
            var
                ItemVariant_LT: Record "Item Variant";
                Vendor_LT: Record Vendor;
                SizesAssigned_LT: Record "BET FN Sizes Assigned";
            begin
                // BEDAV CLI 14.08.15 ..
                Vendor_LT.Get("Buy-from Vendor No.");   // BEDAV USC 08.11.15
                if Vendor_LT."BET FN Purch Only Allowd Vrnts" then begin  // BEDAV USC 08.11.15
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                    ItemVariant_LT.SetRange("Item No.", "No.");
                    ItemVariant_LT.SetRange("BET FN Size Run", "BET FN Size Run");
                    ItemVariant_LT.SetRange("BET FN Colour", "BET FN Colour");

                    if Type = Type::Item then
                        if Page.RunModal(Page::"Item Variants", ItemVariant_LT) = Action::LookupOK then
                            Validate("BET FN Size", ItemVariant_LT."BET FN Size");  // beterna USC 20.04.2017 VALIDATE
                    // BEDAV CLI 07.01.16 ..
                end else
                    if "BET FN Size Run" <> '' then begin
                        SizesAssigned_LT.Reset();
                        SizesAssigned_LT.SetRange("Size Run", "BET FN Size Run");

                        if Page.RunModal(Page::"BET FN Sizes Assigned", SizesAssigned_LT) = Action::LookupOK then
                            Validate("BET FN Size", SizesAssigned_LT.Size);  // beterna USC 20.04.2017 VALIDATE
                    end;
                // .. BEDAV CLI 07.01.16
                // .. BEDAV CLI 14.08.15
            end;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                PurchaseHeader_LT: Record "Purchase Header";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                xVarCode_L: Code[10];
            begin
                // BEDAV CLI 14.08.15, USC 08.11.15 ..
                GetPurchHeader_BETFN(PurchaseHeader_LT, Rec);

                xVarCode_L := "Variant Code";
                PurchaseLineFunctions_LC.VerifyFashionAttributes_FN(Rec, PurchaseHeader_LT, FieldNo("BET FN Size"));
                if xVarCode_L <> "Variant Code" then
                    UpdateDirectUnitCost(FieldNo("BET FN Size"));
            end;
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";

            trigger OnValidate()
            var
                StatisticColour_LT: Record "BET FN Statistic Colour";
                FashSetup_LT: Record "BET FN Fashion Setup";
            begin

                //beterna MTH 15.02.17...
                FashSetup_LT.Get();
                if FashSetup_LT."Source for Colour Description" = FashSetup_LT."Source for Colour Description"::"Statistic Colour" then
                    if "BET FN Statistic Colour Code" <> '' then begin
                        StatisticColour_LT.Get("BET FN Statistic Colour Code");
                        "BET FN Colour Description" := StatisticColour_LT.Description;
                    end else
                        "BET FN Colour Description" := '';
                //...beterna MTH 15.02.17
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if ("No." = FILTER(<> '')) "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."))
            else
            if ("No." = FILTER('')) "BET FN Colour".Code;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PurchaseHeader_LT: Record "Purchase Header";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                xVarCode_L: Code[10];
            begin
                if (CurrFieldNo = FieldNo("BET FN Colour")) and ("BET FN Colour" <> xRec."BET FN Colour") then
                    PurchaseLineFunctions_LC.ColourMgmt_FN(Rec);

                xVarCode_L := "Variant Code";
                GetPurchHeader_BETFN(PurchaseHeader_LT, Rec);
                PurchaseLineFunctions_LC.VerifyFashionAttributes_FN(Rec, PurchaseHeader_LT, FieldNo("BET FN Colour"));
                if xVarCode_L <> "Variant Code" then
                    UpdateDirectUnitCost(FieldNo("BET FN Colour"));
            end;
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                LotCodeChangeNotAllowedErr: Label 'Changing Lot Code is not allowed.';
            begin
                if "BET FN Lot Code" <> '' then begin
                    TestField(Type, Type::Item);
                    TestField("No.");
                end;
                if (xRec."BET FN Lot Code" <> '') and ("BET FN Lot Code" = '') then begin
                    "BET FN Lot Quantity" := 0;
                    "BET FN Lot Quantity Base" := 0;
                    PurchaseLineFunctions_LC.RemoveLotCode_FN(Rec);
                end;

                if "BET FN Lot Code" <> '' then
                    if "BET FN Size" = '' then
                        PurchaseLineFunctions_LC.ExplodeLot_FN(Rec)
                    else
                        Error(LotCodeChangeNotAllowedErr);
            end;
        }
        field(5079218; "BET FN Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            MinValue = 1;

            trigger OnValidate()
            var
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
            begin
                // beterna FD 19.07.18 #1176...
                PurchaseLineFunctions_LC.UpdateLotQuantity_FN(Rec);
                // PurchaseLineCopy_LT := Rec;
                // PurchaseLineCopy_LT.Validate(Quantity,"Lot Quantity (Base)" * "Lot Quantity");
                // Rec := PurchaseLineCopy_LT;
                // ...beterna FD 19.07.18
            end;
        }
        field(5079219; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = true;

            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
            begin
                // BEDAV USC 06.11.15
                if ("Document Type" <> "Document Type"::Order)
                  or (Type <> Type::Item)
                  or (not PurchaseLineFunctions_LC.CheckItemExists_FN(Rec))
                then
                    exit;

                if "BET FN Colour Description" <> xRec."BET FN Colour Description" then
                    if ColoursAssigned_LT.Get("No.", "BET FN Colour") then begin
                        ColoursAssigned_LT."Colour Description" := "BET FN Colour Description";
                        ColoursAssigned_LT.Modify();
                    end;
            end;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            TableRelation = if (Type = CONST(Item),
                                "No." = FILTER(<> '')) "BET FN EAN".Code WHERE("Item No." = FIELD("No."))
            else
            if (Type = CONST(Item),
                                         "No." = FILTER(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                PurchaseLineBuffer_LT: Record "Purchase Line";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
                TestField(Type, Type::Item);
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
                    EAN_LT.Get("BET FN EAN Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                PurchaseLineBuffer_LT := Rec;
                                Validate("No.", EAN_LT."Item No.");
                                //BEDAV MTH 08.08.16...
                                Validate("Variant Code", EAN_LT."Variant Code");
                                UpdateDirectUnitCost(FieldNo("BET FN EAN Code"));
                                "BET FN EAN Code" := PurchaseLineBuffer_LT."BET FN EAN Code";
                                //statt:
                                /*
                                "Variant Code" := EAN_LT."Variant Code";
                                UpdateDirectUnitCost(FieldNo("EAN-Code"));
                                VerifyFashionAttributes_FN(Rec,FieldNo("EAN-Code"));
                                "EAN-Code" := PurchaseLineBuffer_LT."EAN-Code";
                                */
                                //...BEDAV MTH 08.08.16
                            end;
                        EAN_LT."EAN Type"::Lot:
                            begin
                                Validate("No.", EAN_LT."Item No.");
                                Validate("BET FN Lot Code", EAN_LT."Lot Code");
                            end;
                    end;
                end;
            end;
        }
        field(5079221; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(5079227; "BET FN Advertised Quantity"; Decimal)
        {

            CalcFormula = Sum("Warehouse Receipt Line"."Qty. to Receive" WHERE("Source Type" = CONST(39),
                                                                                "Source Subtype" = CONST("1"),
                                                                                "Source No." = FIELD("Document No."),
                                                                                "Source Line No." = FIELD("Line No.")));
            Caption = 'Advertised Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079228; "BET FN Quantity To Overship"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to overship';
            DecimalPlaces = 0 : 3;

            trigger OnValidate()
            var
                Diff_L: Decimal;
            begin
                if CurrFieldNo = FieldNo("BET FN Quantity To Overship") then begin
                    Diff_L := "BET FN Quantity To Overship" - xRec."BET FN Quantity To Overship";
                    if Diff_L <> 0 then
                        if (Quantity + Diff_L) < "Quantity Received" then begin
                            "BET FN Quantity To Overship" := 0;
                            Validate(Quantity, "Outstanding Quantity" + "Quantity Received");
                        end else
                            Validate(Quantity, Quantity + Diff_L);
                end;
            end;
        }
        field(5079229; "BET FN Quantity Overshipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. overshipped';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "BET FN Sales Zone";
        }
        field(5079232; "BET FN Attached To Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";

            trigger OnValidate()
            begin
                if (Type = Type::Item) and ("No." = '') then
                    "BET FN Season" := "BET FN Order Season";
            end;
        }
        field(5079257; "BET FN Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(5079260; "BET FN Cancel Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Posting';
        }
        field(5079261; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';

            trigger OnValidate()
            begin
                if "BET FN Canceled" then begin
                    CalcFields("BET FN Outstanding Qty In Whse");
                    Validate("BET FN Canceled Quantity", "BET FN Canceled Quantity" + "Outstanding Quantity" - "BET FN Outstanding Qty In Whse");
                end else
                    Validate("BET FN Canceled Quantity", 0);
            end;
        }
        field(5079262; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
        }
        field(5079263; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            var
                PurchaseLineCopy_LT: Record "Purchase Line";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                DecimalBuffer_L: Decimal;
                InvalidErr: Label 'Invalid %1.', Comment = '%1';
            begin
                if ("BET FN Canceled Quantity" >= 0) and ("BET FN Canceled Quantity" <= ("Outstanding Quantity" + xRec."BET FN Canceled Quantity")) then begin
                    DecimalBuffer_L := "BET FN Canceled Quantity" - xRec."BET FN Canceled Quantity";

                    PurchaseLineCopy_LT := Rec;
                    Validate(Quantity, Quantity - DecimalBuffer_L);

                    Validate("Direct Unit Cost", PurchaseLineCopy_LT."Direct Unit Cost");
                    Validate("Line Discount %", PurchaseLineCopy_LT."Line Discount %");

                    if "BET FN Canceled Quantity" = 0 then begin
                        "BET FN Cancel Date" := 0D;
                        "BET FN Cancel User" := '';
                        "BET FN Canceled" := false;
                        "BET FN Cancel Reason Code" := '';
                        "BET FN Canceled Amount LCY" := 0;
                    end else begin
                        "BET FN Cancel Date" := WorkDate();
                        "BET FN Cancel User" := UserId();
                        "BET FN Canceled" := true;
                        "BET FN Canceled Amount LCY" := PurchaseLineFunctions_LC.CalcCanceledAmountLCY_FN(PurchaseLineCopy_LT);
                    end;
                end else
                    Error(InvalidErr, FieldCaption("BET FN Canceled Quantity"));
            end;
        }
        field(5079264; "BET FN Cancel User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel User';
            Editable = false;
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            TableRelation = "BET FN Brands Assigned"."Brand Code" WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5079267; "BET FN Vendor Order No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";

            trigger OnValidate()
            begin
                if "BET FN Division" = '' then begin
                    "BET FN Main Waregroup" := '';
                    Validate("Item Category Code", '');
                end;
            end;
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = if ("BET FN Division" = FILTER(<> '')) "BET FN Main Waregroup" WHERE(Division = FIELD("BET FN Division"))
            else
            if ("BET FN Division" = FILTER(= '')) "BET FN Main Waregroup";

            trigger OnValidate()
            begin
                if "BET FN Main Waregroup" = '' then
                    Validate("Item Category Code", '');
            end;
        }
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign';
            TableRelation = Campaign;
        }
        field(5079305; "BET FN Assigned Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
        }
        field(5079306; "BET FN Attached To Item Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Item';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
        }
        field(5079311; "BET FN Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';

            trigger OnValidate()
            var
                VATPostingSetup_LT: Record "VAT Posting Setup";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                CanNotBeNegativeErr: Label '%1 can not be negative.', Comment = '%1';
            begin
                if "BET FN Gross Sales Price LCY" < 0 then
                    Error(CanNotBeNegativeErr, FieldCaption("BET FN Gross Sales Price LCY"));  // BEDAV TK 21.08.2015 Ticket 45

                // BEDAV TK 05.04.2016 Ticket 573...
                if (Type = Type::Item)
                //AND ("No." <> '')    //beterna MTH 15.02.17 ausk. - Artikelanlage auf Bestellzeile
                then
                    // ...BEDAV TK 05.04.2016
                    if VATPostingSetup_LT.Get("VAT Bus. Posting Group", "VAT Prod. Posting Group") then begin
                        if VATPostingSetup_LT."VAT Calculation Type" = VATPostingSetup_LT."VAT Calculation Type"::"Normal VAT" then
                            "Unit Price (LCY)" := Round("BET FN Gross Sales Price LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                        UpdateAmounts();
                        if Type = Type::Item then
                            PurchaseLineFunctions_LC.CalculateProfit_FN(Rec);
                        "BET FN Label Price LCY" := "BET FN Gross Sales Price LCY";
                    end; // BEDAV TK 05.04.2016 Ticket 573
            end;
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1";
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2";
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3";
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4";
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5";
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6";
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7";
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8";
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9";
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10";
        }
        #region [commission]
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";

            trigger OnValidate()
            var
                CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
            begin
                // [commission] ...
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CreatePurchaseCommissionLines(Rec);
                // ... [commission]
            end;
        }
        field(5079362; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";

            trigger OnValidate()
            var
                CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
            begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.UpdatePurchaseCommissionLines(FieldCaption("BET FN Commission Code"), Rec);  // [commission]
            end;
        }
        field(5079363; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Document Commission Ln" WHERE(Type = CONST(Purchase),
                                                                  "Document Type" = FIELD("Document Type"),
                                                                  "Document No." = FIELD("Document No."),
                                                                  "Document Line No." = FIELD("Line No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion [commission]
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "BET FN Order Proposal No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Editable = false;
        }
        field(5079368; "BET FN No Of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Editable = false;
        }
        field(5079370; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Editable = false;

            trigger OnValidate()
            var
                Currency2: Record Currency;
                PurchaseHeader_LT: Record "Purchase Header";
                CurrExchRate_LT: Record "Currency Exchange Rate";
            begin
                GetPurchHeader_BETFN(PurchaseHeader_LT, Rec);
                Currency2.InitRoundingPrecision();                // BEDAV DAN 19.10.16 eigene lokale Variable statt Currency
                if PurchaseHeader_LT."Currency Code" <> '' then
                    "BET FN Net Outstanding Amt LCY" :=
                      Round(
                        CurrExchRate_LT.ExchangeAmtFCYToLCY(
                          GetDate(), "Currency Code",
                          "BET FN Net Outstanding Amount", PurchaseHeader_LT."Currency Factor"),
                        Currency2."Amount Rounding Precision")    // BEDAV DAN 19.10.16 eigene lokale Variable statt Currency
                else
                    "BET FN Net Outstanding Amt LCY" :=
                      Round("BET FN Net Outstanding Amount", Currency2."Amount Rounding Precision");  // BEDAV DAN 19.10.16 eigene lokale Variable statt Currency
            end;
        }
        field(5079371; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Editable = false;
        }
        field(5079372; "BET FN Gross Sales Profit Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 1 : 1;
            Editable = false;
        }
        field(5079373; "BET FN Outstd Gs Sales Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Gross Sales Amount';
        }
        field(5079374; "BET FN Outstd Gs Sales Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outst. Gross Sales Amt. (LCY)';
        }
        field(5079379; "BET FN Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079380; "BET FN Purchase Matrix"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Matrix';
        }
        field(5079381; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079383; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(5079384; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
        }
        field(5079385; "BET FN Status"; Enum "Purchase Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(5079386; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';

            trigger OnValidate()
            begin
                // Funktionalität muss für BC15 komplett neu implementiert werden
                //if ("Shipment Date Ex Work" <> 0D) then
                //    Validate("Expected Receipt Date", CalcDate("Lead Time Calculation", "Shipment Date Ex Work"));
            end;
        }
        field(5079387; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if (Type = Type::Item) and ("No." <> '') then
                    Item_LT.Get("No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                    Validate("BET FN No 2", Item_LT."No. 2");
                    UpdateDirectUnitCost(FieldNo("BET FN No 2"));
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "BET FN No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("No.", Item_LT."No.");
                        UpdateDirectUnitCost(FieldNo("BET FN No 2"));

                        if CurrFieldNo = FieldNo("BET FN No 2") then
                            PurchaseLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);

                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5079388; "BET FN Created From Advc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice Line No.';
        }
        field(5079389; "BET FN Created From Advice No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
        }
        field(5079390; "BET FN Sales Order No Ord Prop"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No. Order Proposal';
            Editable = false;
            TableRelation = if ("Drop Shipment" = CONST(true)) "Sales Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            var
                WhseValidateSourceLine_LC: Codeunit "Whse. Validate Source Line";
                ReservePurchLine_LC: Codeunit "Purch. Line-Reserve";
            begin
                if (xRec."Sales Order No." <> "Sales Order No.") and (Quantity <> 0) then begin
                    ReservePurchLine_LC.VerifyChange(Rec, xRec);
                    WhseValidateSourceLine_LC.PurchaseLineVerifyChange(Rec, xRec);
                end;
            end;
        }
        field(5079391; "BET FN Sales Ord LnNo OrdPrpsl"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Line No. Order Proposal';
            Editable = false;
            TableRelation = if ("Drop Shipment" = CONST(true)) "Sales Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                                                            "Document No." = FIELD("Sales Order No."));

            trigger OnValidate()
            var
                WhseValidateSourceLine_LC: Codeunit "Whse. Validate Source Line";
                ReservePurchLine_LC: Codeunit "Purch. Line-Reserve";
            begin
                if (xRec."Sales Order Line No." <> "Sales Order Line No.") and (Quantity <> 0) then begin
                    ReservePurchLine_LC.VerifyChange(Rec, xRec);
                    WhseValidateSourceLine_LC.PurchaseLineVerifyChange(Rec, xRec);
                end;
            end;
        }
        field(5079392; "BET FN Outstanding Qty In Whse"; Decimal)
        {

            CalcFormula = Sum("Warehouse Receipt Line"."Qty. Outstanding" WHERE("Source Type" = CONST(39),
                                                                                 "Source Subtype" = CONST("1"),
                                                                                 "Source No." = FIELD("Document No."),
                                                                                 "Source Line No." = FIELD("Line No.")));
            Caption = 'Outst. Qty. in Warehouse';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079393; "BET FN Posted Whse Rcpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt No.';
            Enabled = false;
        }
        field(5079394; "BET FN Posted Whse Rcpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt Line No.';
            Enabled = false;
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
            begin
                // BEDAV USC 15.10.15
                if (CurrFieldNo = FieldNo("BET FN Vendor Colour Code")) and ("BET FN Vendor Colour Code" <> xRec."BET FN Vendor Colour Code") then
                    PurchaseLineFunctions_LC.VendorColourMgmt_FN(Rec, CurrFieldNo);
            end;
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                VendorColour_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
            begin
                // BEDAV USC 06.11.15
                if ("Document Type" <> "Document Type"::Order)
                  or (Type <> Type::Item)
                  or (not PurchaseLineFunctions_LC.CheckItemExists_FN(Rec))
                then
                    exit;

                if "BET FN Vendor Colour Desc" <> xRec."BET FN Vendor Colour Desc" then begin
                    Vendor_LT.Get("Buy-from Vendor No.");
                    if Vendor_LT."BET FN Unified Vend Colour Lt" then
                        if VendorColour_LT.Get("Buy-from Vendor No.", "BET FN Vendor Colour Code") then begin
                            VendorColour_LT."Vendor Colour Description" := "BET FN Vendor Colour Desc";
                            VendorColour_LT.Modify();
                        end;
                    if VendorColoursAssigned_LT.Get("No.", "BET FN Colour", "Buy-from Vendor No.", "BET FN Vendor Colour Code") then begin
                        VendorColoursAssigned_LT."Vendor Colour Description" := "BET FN Vendor Colour Desc";
                        VendorColoursAssigned_LT.Modify();
                    end;
                end;
            end;
        }
        field(5079200; "BET FN Vendor Item No."; Text[50])
        {
            Caption = 'BET FN Vendor Item No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                FashionSetup_LT: Record "BET FN Fashion Setup";
                FNValidate_L: Boolean;
                PurchHeader_LT: Record "Purchase Header";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                Text5079201_G: label 'Attention! Item No. %1 is connected with Vendor %2 Vendor Item %3.';
                Text5079202_G: label 'Vendor Item No. of Item No. %1 is %2,  not %3.';
                Text5079203_G: label 'Vendor Item No. is used by %1 another Vendor.';

            begin
                // Fashion...

                //BEDAV DAN 21.10.16 Vermeidung Rekursion
                FNValidate_L := true;

                if ("BET FN Vendor Item No." <> '') and ("No." <> '') and ("BET FN Vendor Item No." = "Vendor Item No.") then begin
                    if Item_LT.Get("No.") and (Item_LT."Vendor Item No." = "BET FN Vendor Item No.") then
                        FNValidate_L := false;
                end;
                if FNValidate_L then begin
                    // ..BEDAV DAN 21.10.16

                    "BET FN Vendor Item No." := UpperCase("BET FN Vendor Item No.");


                    PurchHeader_LT.Get("Document Type", "Document No.");


                    TestField(Type, Type::Item);

                    if ("BET FN Vendor Item No." <> '') and (CurrFieldNo = FieldNo("BET FN Vendor Item No.")) then begin
                        if "No." <> '' then begin
                            Item_LT.Get("No.");
                            if "BET FN Vendor Item No." <> Item_LT."Vendor Item No." then
                                Error(Text5079202_G, "No.", Item_LT."Vendor Item No.", "BET FN Vendor Item No.");
                        end;
                        Item_LT.SetCurrentKey("Vendor Item No.");
                        Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No.");
                        Item_LT.SetRange("Vendor No.", PurchHeader_LT."Buy-from Vendor No.");

                        FashionSetup_LT.Get();
                        if FashionSetup_LT."Item Creation Season Change" then
                            Item_LT.SetRange("BET FN Season", PurchHeader_LT."BET FN Order Season");


                        if Item_LT.Find('-') then begin
                            if Item_LT.Next() = 0 then begin
                                Validate("No.", Item_LT."No.");
                                PurchaseLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                                UpdateDirectUnitCost(FieldNo("Vendor Item No."));
                            end else begin
                                Commit();
                                // BEDAV TK 18.09.2015 Ticket 510
                                // if Page.RunModal(Page:: "Fashion Items by Vendor",Item_LT) = Action::LookupOK then begin
                                if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                                    Validate("No.", Item_LT."No.");
                                    PurchaseLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                                    UpdateDirectUnitCost(FieldNo("Vendor Item No."));
                                end;
                            end;
                        end else begin
                            if CurrFieldNo = FieldNo("BET FN Vendor Item No.") then begin
                                Item_LT.SetRange(Item_LT."Vendor No.");
                                if not Item_LT.IsEmpty() then
                                    Message(Text5079203_G, Item_LT.Count());
                            end;
                            PurchaseLineFunctions_LC.InitRecord_FN(Rec, PurchHeader_LT);
                        end;
                    end;
                    if "Vendor Item No." <> "BET FN Vendor Item No." then
                        Validate("Vendor Item No.", "BET FN Vendor Item No.");
                end;    //BEDAV DAN 21.10.16
                        // ...Fashion
            end;



            trigger onlookup()
            var
                Item_LT: Record Item;
                PurchHeader_LT: Record "Purchase Header";
                PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
            begin
                // Fashion...
                TestField(Type, Type::Item);
                if "BET FN Vendor Item No." <> '' then begin
                    PurchHeader_LT.Get("Document Type", "Document No.");

                    if "Buy-from Vendor No." = '' then
                        "Buy-from Vendor No." := PurchHeader_LT."Buy-from Vendor No.";

                    Item_LT.SetCurrentKey("Vendor Item No.", Item_LT."Vendor No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No.");
                    Item_LT.SetRange("Vendor No.", PurchHeader_LT."Buy-from Vendor No.");
                    if Item_LT.FindFirst() then
                        // BEDAV TK 18.09.2015 Ticket 510
                        // if Page.RunModal(Page::"Fashion Items by Vendor",Item_LT) = Action::LookupOK then begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            Validate("No.", Item_LT."No.");
                            PurchaseLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                            UpdateDirectUnitCost(FieldNo("Vendor Item No."));
                        end;
                end else begin
                    PurchHeader_LT.Get("Document Type", "Document No.");
                    if "Buy-from Vendor No." = '' then
                        "Buy-from Vendor No." := PurchHeader_lt."Buy-from Vendor No.";
                    Item_LT.SetCurrentKey(Item_LT."Vendor No.");
                    Item_LT.SetRange("Vendor No.", PurchHeader_LT."Buy-from Vendor No.");
                    if Item_LT.FindFirst() then
                        // BEDAV TK 18.09.2015 Ticket 510
                        // if Page.RunModal(Page::"Fashion Items by Vendor",Item_LT) = Action::LookupOK then begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            Validate("No.", Item_LT."No.");
                            PurchaseLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                            UpdateDirectUnitCost(FieldNo("Vendor Item No."));
                        end;
                end;
                if "Vendor Item No." <> "BET FN Vendor Item No." then
                    validate("Vendor Item No.", "BET FN Vendor Item No.");

                if ("Vendor Item No." <> '') and ("No." <> '') then
                    PurchaseLineFunctions_LC.InitRecord_FN(Rec, PurchHeader_LT);
                // ...Fashion

            end;
        }

        #region [intercompany]
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Editable = false;
        }
        field(5232603; "BET FN Intercompany Dest Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Line No.';
            Editable = false;
        }
        field(5232606; "BET FN Posted Sales Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. No.';
            Editable = false;
        }
        field(5232607; "BET FN Posted Sales Doc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [innercompany-posting]
        field(5232608; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
        }
        #endregion [innercompany-posting]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(5407702; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5407703; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(5407704; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(5407705; "BET FN Source Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Entry No.';
        }
        field(5407710; "BET FN Freight Charge Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge Line';
        }
        field(5407711; "BET FN IN INVOICE Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVOICE Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(5407712; "BET FN Diff Qty IN INVOIC"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Qty. IN INVOICE';
            DecimalPlaces = 0 : 5;
        }
        field(5407713; "BET FN IN INVOICE Dir Ut Cst"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'IN INVOICE Direct Unit Cost';
        }
        field(5407714; "BET FN IN INVOICE Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'IN INVOICE Amount';
        }
        field(5407715; "BET FN Diff Amt IN INVOIC"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Amount IN INVOICE';
            DecimalPlaces = 2 : 5;
        }
        field(5407716; "BET FN IN INVOIC Line DiscPctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVOICE Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            var
                Currency_LT: Record "Currency";
            begin
                TestStatusOpen();
                GetPurchHeader();
                "Line Discount Amount" :=
                  Round(
                    Round(Quantity * "Direct Unit Cost", Currency_LT."Amount Rounding Precision") *
                    "Line Discount %" / 100,
                    Currency_LT."Amount Rounding Precision");
                "Inv. Discount Amount" := 0;
                "Inv. Disc. Amount to Invoice" := 0;
                UpdateAmounts();
                UpdateUnitCost();
            end;
        }
        #endregion [consignment]
        #region FN KBS
        field(5407830; "BET FN Component Providing D"; Date)
        {

            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
            begin

                // beterna MTH 25.07.18...
                PurchaseComponentLine_LT.Reset();
                PurchaseComponentLine_LT.SetRange("Document Type", "Document Type");
                PurchaseComponentLine_LT.SetRange("Document No.", "Document No.");
                PurchaseComponentLine_LT.SetRange("Document Line No.", "Line No.");
                if not PurchaseComponentLine_LT.IsEmpty() then
                    PurchaseComponentLine_LT.ModifyAll("Providing Date", "BET FN Component Providing D");
                // ...beterna MTH 25.07.18
            end;
        }
        field(5407831; "BET FN Component Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Component Price (LCY)';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                TestField(Type, Type::Item);
                TestField("No.");

                Item_LT.Get("No.");
                Validate("Overhead Rate", Item_LT."Overhead Rate" + "BET FN Component Price LCY");
            end;
        }
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        field(5407833; "BET FN Component Prov Line No"; Integer)
        {
            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = CustomerContent;
        }
        #endregion FN KBS
    }

    keys
    {
        // Fashion Keys:  Document Type,Job No.,Job Task No.
        //                Document Type,Document No.,Type,No.,Size Run,Size,Colour,Lot Code,Location Code,Expected Receipt Date
        //                Document Type,Document No.,Type,No.,Location Code,Colour,Size Run,Direct Unit Cost,Size  => Terminaufteilung
        //                Document Type,Document No.,Type,No.,Colour,Size Run,Expected Receipt Date,Location Code,Size  => Terminaufteilung;
        //                Buy-from Vendor No.,Vendor Item No.,Location Code,Document Type,Type  => Bestellzeil in WE holen
        //                Document Type,Type,No.,Colour,Size Run,Expected Receipt Date,Location Code,Size  => WE-Matrixerfassung
        //                No.,Variant Code,Location Code,Expected Receipt Date,Document Type,Type,Colour,Size,Size Run  => Matrix
        //                Receipt No.,Receipt Line No.,Document Type  => Kommissionsrechnung
        //                Document Type,Type,Buy-from Vendor No.,No.,Variant Code,Location Code,Item Category Code,Expected Receipt Date,Size Run,Size,Colour,Purchaser Code,Due Date
        //                Document Type,Type,Expected Receipt Date  => Auskunft erwarteter WE
        //                EAN-Code,Quantity Received,Outstanding Quantity  => EDI
        //                Document No.,No.,Variant Code,Location Code,Expected Receipt Date,Direct Unit Cost,Line Discount %  => Matrix
        //                No.,Variant Code,Document Type,Type,Location Code,Expected Receipt Date
        //                Document No.,Type,No.,Variant Code,Location Code,Expected Receipt Date,Direct Unit Cost,Line Discount %,Lot Code
        //                Document No.,Status,Document Type,Type,No.,Colour,Size Run,Size,Outstanding Quantity  => Wareneingangsmatrix
        //                Document Type,Order Season,Type,Status,Main Waregroup,Brand,Expected Receipt Date  => Planung
        // alte FN-Keys:
        // key(Key1; "Document Type", "Document No.", "Line No.")
        // {
        // }
        // key(Key2; "Document No.", "Line No.", "Document Type")
        // {
        //     Clustered = true;
        //     MaintainSIFTIndex = false;
        // }
        // key(Key3; "Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date")
        // {
        //     SQLIndex = "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date", "Document Type", Type;
        //     SumIndexFields = "Outstanding Qty. (Base)";
        // }
        // key(Key4; "Document Type", "Pay-to Vendor No.", "Currency Code", "Document No.")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Outstanding Amount", "Amt. Rcd. Not Invoiced", "Outstanding Amount (LCY)", "Amt. Rcd. Not Invoiced (LCY)";
        // }
        // key(Key5; "Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Location Code", "Expected Receipt Date")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SQLIndex = "Pay-to Vendor No.", "Currency Code", "Document Type";
        //     SumIndexFields = "Outstanding Qty. (Base)";
        // }
        // key(Key6; "Document Type", "Pay-to Vendor No.", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Currency Code", "Document No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Outstanding Amount", "Amt. Rcd. Not Invoiced", "Outstanding Amount (LCY)", "Amt. Rcd. Not Invoiced (LCY)";
        // }
        // key(Key7; "Document Type", "Blanket Order No.", "Blanket Order Line No.")
        // {
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Blanket Order No.", "Blanket Order Line No.", "Document Type";
        // }
        // key(Key8; "Document Type", Type, "Prod. Order No.", "Prod. Order Line No.", "Routing No.", "Operation No.")
        // {
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Prod. Order No.", "Prod. Order Line No.", "Routing No.", "Operation No.", "Document Type", Type;
        // }
        // key(Key9; "Document Type", "Document No.", "Location Code")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Document No.", "Location Code", "Document Type";
        //     SumIndexFields = Amount, "Amount Including VAT";
        // }
        // key(Key10; "Document Type", "Receipt No.", "Receipt Line No.")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key11; Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Expected Receipt Date")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key12; "Document Type", "Buy-from Vendor No.", Type, "Expected Receipt Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Buy-from Vendor No.", Type, "Expected Receipt Date", "Document Type";
        // }
        // key(Key13; "Document Type", "Job No.", "Job Task No.", "Document No.")
        // {
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Job No.", "Job Task No.", "Document Type";
        //     SumIndexFields = "Outstanding Amt. Ex. VAT (LCY)", "A. Rcd. Not Inv. Ex. VAT (LCY)";
        // }
        // key(Key19; "Document Type", "Document No.", Type, "No.", "Size Run", Size, Colour, "Lot Code", "Location Code", "Expected Receipt Date")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = Quantity, "Outstanding Quantity", "Lot Quantity (Base)", "Lot Quantity";
        // }
        // key(Key20; "Document Type", "Document No.", Type, "No.", "Location Code", Colour, "Size Run", "Direct Unit Cost", Size)
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key21; "Document Type", "Document No.", Type, "No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size)
        // {
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Document No.", "No.", Colour, "Size Run", Type, "Expected Receipt Date", "Location Code", Size, "Document Type";
        //     SumIndexFields = Quantity, "Outstanding Quantity";
        // }
        // key(Key22; "Buy-from Vendor No.", "Vendor Item No.", "Location Code", "Document Type", Type)
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key23; "Document Type", Type, "No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size)
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key24; "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Document Type", Type, Colour, Size, "Size Run")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Outstanding Qty. (Base)", "Net Outstanding Amount (LCY)", "Outst. Gross Sales Amt. (LCY)";
        // }
        // key(Key25; "Receipt No.", "Receipt Line No.", "Document Type")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Outstanding Qty. (Base)";
        // }
        // key(Key26; "Document Type", Type, "Buy-from Vendor No.", "No.", "Variant Code", "Location Code", "Item Category Code", "Expected Receipt Date", "Size Run", Size, Colour, "Purchaser Code", "Due Date")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key27; "Document Type", Type, "Expected Receipt Date")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key28; "EAN-Code", "Quantity Received", "Outstanding Quantity")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Outstanding Quantity";
        // }
        // key(Key29; "Document No.", "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = Quantity;
        // }
        // key(Key30; "No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Outstanding Quantity";
        // }
        // key(Key31; "Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %", "Lot Code")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = Quantity, "Outstanding Quantity";
        // }
        // key(Key32; "Document No.", Status, "Document Type", Type, "No.", Colour, "Size Run", Size, "Outstanding Quantity")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Outstanding Quantity";
        // }
        // key(Key33; "Document Type", "Order Season", Type, Status, "Main Waregroup", Brand, "Expected Receipt Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SQLIndex = "Order Season", Type, Status, "Main Waregroup", Brand, "Expected Receipt Date", "Document Type";
        //     SumIndexFields = "Outstanding Qty. (Base)", "Net Outstanding Amount (LCY)", "Outst. Gross Sales Amt. (LCY)";
        // }
        key(Key1; "BET FN Colour", "BET FN Size Run", "BET FN Size", "BET FN EAN Code")
        {
        }
    }

    local procedure GetItem_BETFN(var Item_PT: Record Item; ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then
            Item_PT.get(ItemNo_P);
    end;

    local procedure GetPurchHeader_BETFN(var PurchHeader_PT: Record "Purchase Header"; PurchaseLine_PT: Record "Purchase Line")
    begin
        PurchHeader_PT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
    end;
}
