/// <summary>
/// [cronus-table-extensions]
/// Modules: [item-request] [consignment] [commission] [innercompany-posting] [intercompany] [return-registration]
/// </summary>
tableextension 5079436 "BET FN Sales Line Ext" extends "Sales Line"
{

    // 
    // FK,KBS,TB
    // 
    // BEDAV USC 05.12.14 TableData Ship-to Address=rm
    // BEDAV LT 30.10.14 Preis von letzter Rechnung: Zeilenrabatt mit holen u. diesen nicht durch Kopfrabatt überschreiben
    // BEDAV USC 07.11.14 Erzeugen von Provisionszeilen, wenn Erfassung der VK-Zeile über EAN erfolgt
    // BEDAV USC 17.11.14 wenn zugehörige WA-Zeile vorhanden ist, dann darf keine Stornierung der VK-Zeile möglich sein
    // BEDAV LT 28.11.14 FindLastInvoicePrice_FN Preis u. nicht Betrag/Menge, da sonst nochmals Zeilenrabatt abgezogen wird
    // BEDAV USC 02.12.14 Fkt. VerifyFashionAttributes_FN: EXIT anstatt TESTFIELD
    // BEDAV SF 19.03.15 Anp. FindLastInvoicePrice_FN --> Filter auf SalesTo
    // BEDAV LT 24.03.15 Erhöhung Menge im Auftrag auch wenn WA vorhanden ist
    // BEDAV LT 24.03.15 Permission "rm" für Tabelle 111 (analog T39 für Einkaufslieferzeile)
    // BEDAV SF 28.03.15 new fields 5079415..5079416
    // BEDAV LT 20.04.15 Storno Menge --> Storno Restmenge abzügl. WA-Menge muss wieder möglich sein
    // BEDAV LT 20.04.15 CalcRealizedGrossSalesPrice_FN Beachtung Belege in Fremdwährung
    // BEDAV bg SF 22.04.15 Prüfung Verfügbarkeiten auf in Validierung Menge wenn Erforderlich
    // BEDAV SF 04.05.15 new fkt. ProvManualChange, ChangeWhseShipmentDateOnSalesLines, ChangeReturnReason
    // BEDAV TK 09.07.2015 Ticket 470 Fehler im Lot Handling löschen eines Lots geht nicht.
    // BEDAV TK 07.08.2015 Ticket 29 Berücksichtigung von Preis Incl. MwSt
    // BEDAV LT 11.08.15 Field 5079417
    // BEDAV USC 26.10.15 Anpassung an neues Farbdatenmodell
    // BEDAV SF 18.02.16 key Document Type,Document No.,Type,No. Anpassung SQLINDEX von Document No.,No.,Document Type,Type auf Document No.,Document Type,Type,No.,Line No. --> Buchungsfkt. verwendet diesen!!!
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // BEDAV SF 26.02.16 new fields 5079418..5079419, Mengen Prüfung (Menge in Rechnung etc.)
    // BEDAV TK 07.03.2016
    //       - Felder "Prepmt. Amount Inv. (LCY)" und "Prepmt. VAT Amount Inv. (LCY)" in VSift ergänzt
    //       - Index "Document Type,Sell-to Customer No.,Shipment No." - Sift eingeschaltet
    //       - Index "Attached to Line No.,Line No." ergänzt
    // BEDAV CLI 08.04.16 Quantity in Cr. Memo füllen + zurücksetzen
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    //                   #745 "Amount (LCY)" leeren bei Menge 0
    //                   #748 Felder 5079415 und 5079416 reaktiviert, benötigt u.a. für EDI
    // BEDAV TJ 08.02.17 new field 5232604
    // BEDAV TJ 13.02.17 Innercompany
    // beterna USC 28.11.17 Due Date von Header auf Line übertragen (#1049)
    // beterna OST 12.01.18 Be.Commerce-Umstellung auf Events
    // beterna MTH 08.03.18 Löschen der Provisionzeilen als Event ausgelagert
    // beterna SFI 08.06.18 Ticket 1118 EP bei Zugang (retoure)
    // beterna SFI 06.07.18 Permissions ergänzt: Return Receipt Line=rm
    // beterna SFI 09.07.18 Farbsaisons prüfen
    // beterna MTH 25.07.18 KBS - Felder 5407832..5407833
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna BL 30.07.2018 #1125 keine Prüfung aus Restmengen im WA wenn Rekla/Gutschrift
    // beterna CLI 02.11.2018 #1117 - Check Item Creation from Description -> Fashion Setup used instead of Sales Setup
    // beterna CLI 06.12.18 Upgrade auf BC 130 CU1
    // beterna CLI 09.12.2018 - Feld 5712 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken
    // beterna SKe 03.06.2019 - Feld 5407701..5407704.
    // beterna KWE 05.08.2019 - Unbenutzte Fkt. entfernt
    //                        - Fkt. "ExplodeLot_FN", "RemoveLotCode_FN", "UpdateLotQuantity_FN" in COD 5079401 ausgelagert
    // beterna KWE 06.08.2019 - Fkt. "GetItemVariant_FN", "GetEAN_FN", "QtyChangeCheckWhse_FN", "FindLastInvoicePrice_FN",
    //                          "GetSingleFashionAttributes_FN", "ReservationIsDisabled_FN", "GetUnitCost_FN",
    //                          "MatrixOpenPrefacing_FN", "CheckAvailabilityInSalesOrderLine_FN", "ProvManualChange_FN",
    //                          "ChangeWhseShipmentDateOnSalesLines_FN", "ChangeReturnReason_FN", "GetWeights_FN" in COD5079401 ausgelagert
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen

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
                Item_LT: Record Item;
                ItemCat_LT: Record "Item Category";
            begin
                if (Type = Type::Item) then
                    if ("No." <> '') then begin
                        // beterna CLI 06.12.18...
                        // GetItem();
                        // TestField("Ident Numbers Type",Item."Ident Numbers Type");
                        GetItem(Item_LT);
                        TestField("BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
                        // ...beterna CLI 06.12.18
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
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN Size Run"));

                // Set size run, size and colour or variant code
                SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN Size"));

                // Set size run, size and colour or variant code
                SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN Colour"));

                // Set size run, size and colour or variant code
                SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("No."));
            ToolTip = 'Specifies the Lot Code.';
            trigger OnValidate()
            var
                SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                LotCodeChangeNotAllowedErr: Label 'Changing Lot Code is not allowed.';
            begin
                if "BET FN Lot Code" <> '' then begin
                    TestField(Type, Type::Item);
                    TestField("No.");
                end;
                if (xRec."BET FN Lot Code" <> '') and ("BET FN Lot Code" = '') then begin
                    "BET FN Lot Quantity" := 0;
                    "BET FN Lot Quantity Base" := 0;
                    SalesLineFunctions_LC.RemoveLotCode_FN(Rec);
                end;

                if "BET FN Lot Code" <> '' then
                    if "BET FN Size" = '' then
                        SalesLineFunctions_LC.ExplodeLot_FN(Rec)
                    else
                        Error(LotCodeChangeNotAllowedErr);
            end;
        }
        field(5079218; "BET FN Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 0;
            ToolTip = 'Specifies the Lot Quantity.';
            trigger OnValidate()
            var
                SalesLineCopy_LT: Record "Sales Line";
            begin
                // lokale Variable, da sonst der Betrag nicht aktualisiert wird
                SalesLineCopy_LT := Rec;
                SalesLineCopy_LT.Validate(Quantity, "BET FN Lot Quantity Base" * "BET FN Lot Quantity");
                Rec := SalesLineCopy_LT;
            end;
        }
        field(5079219; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            ToolTip = 'Specifies the Lot Quantity (Base).';
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN EAN".Code where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                SalesLineBuffer_LT: Record "Sales Line";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN EAN Code"));

                TestField(Type, Type::Item);
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
                    EAN_LT.Get("BET FN EAN Code");
                    EAN_LT.TestField("EAN Type", EAN_LT."EAN Type"::"Item Variant");
                    SalesLineBuffer_LT := Rec;
                    Validate("No.", EAN_LT."Item No.");
                    Validate("Variant Code", EAN_LT."Variant Code");

                    "BET FN EAN Code" := SalesLineBuffer_LT."BET FN EAN Code";
                    UpdateUnitPrice(FieldNo("BET FN EAN Code"));
                end;
            end;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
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
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        #region [commission]
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
            trigger OnValidate()
            var
                CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
            begin
                // [commission]
                CommissionMgt_LC.UpdateSalesCommissionLines(CopyStr(FieldName("BET FN Agent No"), 1, 100), Rec);
            end;
        }
        #endregion [commission]
        field(5079362; "BET FN Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
        }
        field(5079363; "BET FN Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
        }
        field(5079364; "BET FN Customer Type"; Enum "BET FN Customer Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
            ObsoleteState = Pending;
            ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
            ObsoleteTag = '22.4';
        }
        field(5079367; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
            trigger OnValidate()
            var
                CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
            begin
                // [commission]
                CommissionMgt_LC.UpdateSalesCommissionLines(CopyStr(FieldName("BET FN Commission Code"), 1, 100), Rec);
            end;
        }
        field(5079368; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Document Commission Ln" where(Type = const(Sale),
                                                                  "Document Type" = field("Document Type"),
                                                                  "Document No." = field("Document No."),
                                                                  "Document Line No." = field("Line No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Commission Lines.';
        }
        field(5079376; "BET FN Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
        }
        field(5079377; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            ToolTip = 'Specifies if the record is canceled.';
            trigger OnValidate()
            // var
            // WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
            // Text001_L: Label 'Sales Line cannot be canceled, because there is an depending Warehouse Shipment Line (%1, Line No. %2).';
            begin
                if "BET FN Canceled" then begin
                    // BEDAV LT 20.04.15 Storno von Restmenge abzüglich WA Menge muss wieder möglich sein!...
                    /*
                    // BEDAV USC 17.11.14...
                    // statt:
                    // CalcFields("Outst. Qty. in Warehouse");
                    // Validate("Canceled Quantity","Canceled Quantity" + "Outstanding Quantity" - "Outst. Qty. in Warehouse");

                    // wenn WA vorhanden, dann darf keine Stornierung möglich sein
                    WarehouseShipmentLine_LT.Reset();
                    WarehouseShipmentLine_LT.SetRange("Source Type",37);
                    WarehouseShipmentLine_LT.SetRange("Source Subtype",1);
                    WarehouseShipmentLine_LT.SetRange("Source No.","Document No.");
                    WarehouseShipmentLine_LT.SetRange("Source Line No.","Line No.");
                    if WarehouseShipmentLine_LT.FindFirst() then
                      Error(Text001_L,WarehouseShipmentLine_LT."No.",WarehouseShipmentLine_LT."Line No.")
                    else
                      // wenn kein WA vorhanden, wird Restmenge storniert
                      Validate("Canceled Quantity","Canceled Quantity" + "Outstanding Quantity");
                    // ...BEDAV USC 17.11.14
                    */

                    CalcFields("Whse. Outstanding Qty.");
                    Validate("BET FN Canceled Quantity", "BET FN Canceled Quantity" + "Outstanding Quantity" - "Whse. Outstanding Qty.");
                    //...BEDAV LT 20.04.15
                end else
                    Validate("BET FN Canceled Quantity", 0);

            end;
        }
        field(5079378; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
            ToolTip = 'Specifies the Cancel Date.';
        }
        field(5079379; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the canceled quantity.';
            trigger OnValidate()
            var
                SalesLineSave_LT: Record "Sales Line";
                SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                DecimalBuffer_L: Decimal;
                InvalidDataErr: Label 'Invalid %1.', Comment = '%1';
            begin
                if ("BET FN Canceled Quantity" >= 0) and ("BET FN Canceled Quantity" <= ("Outstanding Quantity" + xRec."BET FN Canceled Quantity")) then begin
                    DecimalBuffer_L := "BET FN Canceled Quantity" - xRec."BET FN Canceled Quantity";
                    SalesLineSave_LT := Rec;
                    Validate(Quantity, Quantity - DecimalBuffer_L);
                    Validate("Unit Price", SalesLineSave_LT."Unit Price");
                    Validate("Line Discount %", SalesLineSave_LT."Line Discount %");
                    if "BET FN Canceled Quantity" = 0 then begin
                        "BET FN Cancel Date" := 0D;
                        "BET FN Canceled" := false;
                        "BET FN Cancel Reason Code" := '';
                        "BET FN Canceled Amount LCY" := 0;
                    end else begin
                        "BET FN Cancel Date" := WorkDate();
                        "BET FN Canceled" := true;
                        "BET FN Canceled Amount LCY" := SalesLineFunctions_LC.CalcCanceledAmountLCY_FN(SalesLineSave_LT);
                    end;
                end else
                    Error(InvalidDataErr, FieldCaption("BET FN Canceled Quantity"));
            end;
        }
        field(5079380; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
        }
        field(5079381; "BET FN Quantity To Package"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                "BET FN Quantity To Pkg Base" := UOMMgt_GC.CalcBaseQty("BET FN Quantity To Package", "Qty. per Unit of Measure");
            end;
        }
        field(5079382; "BET FN Quantity To Pkg Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5079383; "BET FN Outstanding Qty In Whse"; Decimal)
        {

            CalcFormula = sum("Warehouse Shipment Line"."Qty. Outstanding" where("Source Type" = const(37),
                                                                                  "Source Subtype" = const("1"),
                                                                                  "Source No." = field("Document No."),
                                                                                  "Source Line No." = field("Line No.")));
            Caption = 'Outst. Qty. in Warehouse';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ObsoleteTag = '23.0';
            ObsoleteReason = 'Removed';
            ObsoleteState = Removed;
        }
        field(5079384; "BET FN Outstd Qty In Whse Base"; Decimal)
        {

            CalcFormula = sum("Warehouse Shipment Line"."Qty. Outstanding (Base)" where("Source Type" = const(37),
                                                                                         "Source Subtype" = const("1"),
                                                                                         "Source No." = field("Document No."),
                                                                                         "Source Line No." = field("Line No.")));
            Caption = 'Outst. Qty. in Whs. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        #region [distribution]
        field(5079385; "BET FN Block Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order Quantity';
        }
        field(5079386; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            TableRelation = "Sales Line"."Document No." where("Document Type" = const(Order));
        }
        field(5079387; "BET FN Attached To Blk Ord Ln"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order Line';
            TableRelation = "Sales Line"."Line No." where("Document Type" = const(Order),
                                                           "Document No." = field("Blanket Order No."));
        }
        #endregion [distribution]
        field(5079388; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the value of the Cancel Reason Code field.';
        }
        field(5079389; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the value of the Canceled Amount (LCY) field.';
        }
        field(5079390; "BET FN Substitute Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order No.';
            Editable = false;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order),
                                                        "No." = field("BET FN Substitute Order No"));
        }
        field(5079391; "BET FN Substitute Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order Line No.';
            Editable = false;
        }
        field(5079392; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order No.';
            Editable = false;
            TableRelation = "Sales Header" where("Document Type" = const("Return Order"),
                                                  "No." = field("BET FN From Return Order No"));
        }
        field(5079393; "BET FN From Return Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order Line No.';
            Editable = false;
        }
        field(5079394; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079395; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079396; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079397; "BET FN Price From Sales Inv No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. No.';
            Editable = false;
            TableRelation = "Sales Invoice Header";
        }
        field(5079398; "BET FN Pr Frm Sales Inv Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. Line No.';
            Editable = false;
            TableRelation = "Sales Invoice Line"."Line No." where("Document No." = field("BET FN Price From Sales Inv No"));
        }
        field(5079399; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Editable = false;

            trigger OnValidate()
            var
                Currency2: Record Currency;
            begin
                BETFNGetSalesHeader();
                Currency2.InitRoundingPrecision();
                if SalesHeader_GT."Currency Code" <> '' then
                    "BET FN Net Outstanding Amt LCY" :=
                      Round(
                        CurrExchRate_GT.ExchangeAmtFCYToLCY(
                          GetDate_BETFN(), "Currency Code",
                          "BET FN Net Outstanding Amount", SalesHeader_GT."Currency Factor"),
                        Currency2."Amount Rounding Precision")
                else
                    "BET FN Net Outstanding Amt LCY" :=
                      Round("BET FN Net Outstanding Amount", Currency2."Amount Rounding Precision");
            end;
        }
        field(5079400; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Editable = false;
        }
        field(5079401; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079402; "BET FN Comment"; Boolean)
        {

            CalcFormula = exist("Sales Comment Line" where("Document Type" = field("Document Type"),
                                                            "No." = field("Document No."),
                                                            "Document Line No." = field("Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079403; "BET FN Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(5079404; "BET FN Status"; Enum "Sales Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(5079405; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        #region [distribution]
        field(5079406; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        #endregion [distribution]
        field(5079407; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(5079408; "BET FN Invoice Disc Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount (LCY)';
            Editable = false;
        }
        field(5079409; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."));
        }
        field(5079410; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5079411; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            ToolTip = 'Specifies the No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
                IsHandled: Boolean;
            begin
                BETFNBeforeOnLookUpNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                Item_LT.Reset();
                if (Type = Type::Item) and ("No." <> '') then
                    Item_LT.Get("No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                    Validate("BET FN No 2", Item_LT."No. 2");
                    UpdateUnitPrice(FieldNo("BET FN No 2"));
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                IsHandled: Boolean;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                BETFNBeforeOnValidateNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                if "BET FN No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("No.", Item_LT."No.");
                        UpdateUnitPrice(FieldNo("BET FN No 2"));
                        if CurrFieldNo = FieldNo("BET FN No 2") then
                            SalesLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5079413; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
        }
        field(5079414; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (LCY)';

            trigger OnValidate()
            var
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
            begin
                // [consignment]
                if (Rec."BET FN Real Gs Sales Pr LCY" <> xRec."BET FN Real Gs Sales Pr LCY") then
                    BETFNSalesLineFunctions.CalcUnitCostConsignment(Rec);
            end;
        }
        field(5079415; "BET FN Posted Whse Shpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. No.';
        }
        field(5079416; "BET FN Posted Whse Shpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. Line No.';
        }
        field(5079417; "BET FN Return Reason Desc"; Text[100])
        {

            CalcFormula = lookup("Return Reason".Description where(Code = field("Return Reason Code")));
            Caption = 'Return Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Return Reason Description.';
        }
        field(5079418; "BET FN Posted Whse Shpt No2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Geb. Warenausgangsnr.';
            ObsoleteState = Pending;
            ObsoleteReason = '#19306 Pending removal - field will be removed in the future. Use Field 5079415 "BET FN Posted Whse Shpt No", references to old field also modified.';
            ObsoleteTag = '24.5';
        }
        field(5079419; "BET FN Post Whse Shpt FrtCstLn"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse.Ship.FreigtCost Line No.';
        }
        field(5079420; "BET FN Quantity in Request"; Decimal)
        {
            Caption = 'Quantity in Item Request';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Source Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Src Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Editable = false;
        }
        field(5232603; "BET FN Intercompany Src Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [innercompany-posting]
        field(5232604; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
        }
        #endregion [innercompany-posting]
        #region [ic-drop-shipping]
        field(5232605; "BET FN ICDS Company Name"; Text[30])
        {
            Caption = 'IC Drop Shipping Company Name';
            DataClassification = CustomerContent;
            TableRelation = Company;
        }
        field(5232606; "BET FN ICDS Sales Doc. No."; Code[20])
        {
            Caption = 'IC Drop Shipping Sales Doc. No.';
            DataClassification = CustomerContent;
        }
        field(5232607; "BET FN ICDS Sales Doc. L. No."; Integer)
        {
            Caption = 'IC Drop Shipping Sales Doc. Line No.';
            DataClassification = CustomerContent;
        }
        field(5232608; "BET FN Purch. Return O. No."; Code[20])
        {
            Caption = 'Purchase Return Order No.';
            DataClassification = CustomerContent;
        }
        field(5232609; "BET FN Purch. Return O. L. No."; Integer)
        {
            Caption = 'Purchase Return Order Line No.';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
        field(5407701; "BET FN Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
        }
        field(5407702; "BET FN Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
        }
        field(5407703; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
        }
        field(5407704; "BET FN Source Line No"; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
        }
        field(5407705; "BET FN Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table No.';
        }
        field(5407706; "BET FN Source Record ID"; RecordId)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Record ID';
            ObsoleteState = Pending;
            ObsoleteReason = 'Pending removal';
            ObsoleteTag = '22.3';
        }
        field(5407707; "BET FN Source System ID"; Guid)
        {
            DataClassification = CustomerContent;
            Caption = 'Source System ID';
        }
        #region [return-registration]
        field(5407710; "BET FN Registered Quantity"; Decimal)
        {
            Caption = 'Registered Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how many units were registered for return.';
        }
        #endregion [return-registration]
        #region FN KBS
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
        // Fashion Keys: Document Type,Document No.,Type,No.,Size Run,Size,Colour,Lot Code,Location Code,Shipment Date
        //               No.,Variant Code,Location Code,Shipment Date,Type,Latest Shipment Date
        //               Document No.,No.,Variant Code,Location Code,Shipment Date,Latest Shipment Date,Unit Price,Suggested Retail Price,Line Discount %,Type
        //               No.,Order Type (variable),Completely Shipped,Status,Block Order,Type,Priority,Order Date
        //               Document Type,Sell-to Customer No.,Type,Shipment Date,Order Date
        //               Document Type,Type,No.,Shipment Date,Size Run,Colour,Document No.,Location Code,Size,Sell-to Customer No.
        //               Document Type,Type,No.,Size Run,Colour,Shipment Date,Document No.,Sell-to Customer No.
        //               Location Code,Item Category Code,Brand,Document Type,Type,No.,Sell-to Customer No.,Shipment Date
        //               Document Type,Document No.,EAN-Code
        //               Sell-to Customer No.,Type,Shipment Date,Order Date,Document Type
        // 
        // Alte Fashion Keys:

        key("BET FN Key2"; "Document No.", "Line No.", "Document Type")
        {
        }
        key("BET FN Key3"; "No.", "Variant Code", "Location Code", "Document Type", Type, "Document No.", "Drop Shipment", "Shipment Date", "Line No.")
        {
        }
        key(BETFNKey4; "Bill-to Customer No.", "Currency Code", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            SumIndexFields = "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)", "Return Rcd. Not Invd. (LCY)", "Prepmt. Amount Inv. (LCY)", "Prepmt. VAT Amount Inv. (LCY)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BETFNKey5" instead.';
            ObsoleteTag = '25.1';
       }
        key(BETFNKey5; "Bill-to Customer No.", "Currency Code", "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)", "Return Rcd. Not Invd. (LCY)", "Prepmt. Amount Inv. (LCY)", "Prepmt. VAT Amount Inv. (LCY)";
        }
        key("BET FN Key7"; "Blanket Order No.", "Blanket Order Line No.", "Document Type")
        {
        }

        key("BET FN Key9"; "Shipment No.", "Shipment Line No.", "Document Type", "Document No.", "Line No.")
        {
        }
        key(BETFNKey11; "Sell-to Customer No.", "Shipment No.", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            SumIndexFields = "Outstanding Amount (LCY)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BETFNKey12" instead.';
            ObsoleteTag = '25.1';
        }
        key(BETFNKey12; "Sell-to Customer No.", "Shipment No.", "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Amount (LCY)";
        }
        key("BET FN Key15"; "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Lot Code")
        {
        }

        key("BET FN Key18"; "BET FN Order Type Variable", "BET FN Status", "BET FN Block Order", "BET FN Priority", "BET FN Order Date")
        {
        }

        key("BET FN Key23"; "BET FN EAN Code")
        {
        }
        key(BETFNKey24; "Sell-to Customer No.", Type, "Shipment Date", "Document Type", "Document No.", "Line No.")
        {
            IncludedFields = "Outstanding Quantity", "Shipped Not Invoiced", "Quantity Shipped";
        }
        key("BET FN Key25"; "Attached to Line No.", "Line No.")
        {
        }
        key("BET FN Key26"; "Purchase Order No.", "Purch. Order Line No.")
        {
        }
        #region [multi-channel]
        key("BET FN Key27"; "BET FN Posted Whse Shpt No", "BET FN Posted Whse Shpt Ln No")
        {
        }
        #endregion [multi-channel]
    }

    var
        Currency_GT: Record Currency;
        CurrExchRate_GT: Record "Currency Exchange Rate";
        SalesHeader_GT: Record "Sales Header";
        UOMMgt_GC: Codeunit "Unit of Measure Management";

    /// <summary>
    /// GetSalesHeader_BETFN.
    /// </summary>
    [Obsolete('#25904 Pending removal - replaced by procedure BETFNGetSalesHeader', '22.1')]
    procedure GetSalesHeader_BETFN()
    begin
        // beterna SKe 04.02.2020
        GetSalesHeader(SalesHeader_GT, Currency_GT);
    end;

    /// <summary>
    /// BETFNGetSalesHeader.
    /// </summary>
    procedure BETFNGetSalesHeader()
    begin
        // beterna SKe 04.02.2020
        GetSalesHeader(SalesHeader_GT, Currency_GT);
    end;

    /// <summary>
    /// BETFNGetSalesHeader.
    /// </summary>
    /// <param name="OutSalesHeader">VAR Record "Sales Header".</param>
    /// <param name="OutCurrency">VAR Record Currency.</param>
    procedure BETFNGetSalesHeader(var OutSalesHeader: Record "Sales Header"; var OutCurrency: Record Currency)
    begin
        // beterna SKe 04.02.2020
        TestField("Document No.");
        if ("Document Type" <> SalesHeader_GT."Document Type") or ("Document No." <> SalesHeader_GT."No.") then begin
            SalesHeader_GT.Get("Document Type", "Document No.");
            if SalesHeader_GT."Currency Code" = '' then
                Currency_GT.InitRoundingPrecision()
            else begin
                SalesHeader_GT.TestField("Currency Factor");
                Currency_GT.Get(SalesHeader_GT."Currency Code");
                Currency_GT.TestField("Amount Rounding Precision");
            end;
        end;
        OutSalesHeader := SalesHeader_GT;
        OutCurrency := Currency_GT;
    end;

    local procedure GetDate_BETFN(): Date
    begin
        // beterna SKe 04.02.2020s
        GetSalesHeader();
        if SalesHeader_GT."Posting Date" <> 0D then
            exit(SalesHeader_GT."Posting Date");
        exit(WorkDate());
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNBeforeOnLookUpNo2(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNBeforeOnValidateNo2(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}
