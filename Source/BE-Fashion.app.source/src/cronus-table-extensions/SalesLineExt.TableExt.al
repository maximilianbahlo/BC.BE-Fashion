/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079436 "Sales Line Ext" extends "Sales Line"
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
    // Fashion BC,FK,IC,KBS,KONSI,PROV,TB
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

    // Alte Fashion Keys:
    // key(Key1; "Document Type", "Document No.", "Line No.")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = Amount, "Amount Including VAT", "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)";
    // }
    // key(Key2; "Document No.", "Line No.", "Document Type")
    // {
    //     Clustered = true;
    //     MaintainSIFTIndex = false;
    // }
    // key(Key3; "Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Shipment Date")
    // {
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "No.", "Variant Code", "Drop Shipment", "Location Code", "Shipment Date", "Document Type", Type;
    //     SumIndexFields = "Outstanding Qty. (Base)";
    // }
    // key(Key4; "Document Type", "Bill-to Customer No.", "Currency Code", "Document No.")
    // {
    //     SQLIndex = "Bill-to Customer No.", "Currency Code", "Document Type";
    //     SumIndexFields = "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)", "Return Rcd. Not Invd. (LCY)", "Prepmt. Amount Inv. (LCY)", "Prepmt. VAT Amount Inv. (LCY)";
    // }
    // key(Key5; "Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Location Code", "Shipment Date")
    // {
    //     Enabled = false;
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Outstanding Qty. (Base)";
    // }
    // key(Key6; "Document Type", "Bill-to Customer No.", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Currency Code", "Document No.")
    // {
    //     Enabled = false;
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)";
    // }
    // key(Key7; "Document Type", "Blanket Order No.", "Blanket Order Line No.")
    // {
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "Blanket Order No.", "Blanket Order Line No.", "Document Type";
    // }
    // key(Key8; "Document Type", "Document No.", "Location Code")
    // {
    //     Enabled = false;
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "Document No.", "Location Code", "Document Type";
    // }
    // key(Key9; "Document Type", "Shipment No.", "Shipment Line No.")
    // {
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "Shipment No.", "Shipment Line No.", "Document Type", "Document No.", "Line No.";
    // }
    // key(Key10; Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Shipment Date")
    // {
    //     MaintainSIFTIndex = false;
    //     MaintainSQLIndex = false;
    //     SQLIndex = "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", Type, "Shipment Date";
    // }
    // key(Key11; "Document Type", "Sell-to Customer No.", "Shipment No.", "Document No.")
    // {
    //     SQLIndex = "Sell-to Customer No.", "Shipment No.", "Document Type";
    //     SumIndexFields = "Outstanding Amount (LCY)";
    // }
    // key(Key12; "Job Contract Entry No.")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key13; "Document Type", "Document No.", "Qty. Shipped Not Invoiced")
    // {
    //     Enabled = false;
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "Document No.", "Qty. Shipped Not Invoiced", "Document Type";
    // }
    // key(Key14; "Document Type", "Document No.", Type, "No.")
    // {
    //     Enabled = false;
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "Document No.", "Document Type", Type, "No.", "Line No.";
    // }
    // key(Key15; "Document Type", "Document No.", Type, "No.", "Size Run", Size, Colour, "Lot Code", "Location Code", "Shipment Date")
    // {
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "Document No.", "No.", "Size Run", Size, Colour, "Lot Code", "Location Code", "Shipment Date", "Document Type", Type;
    //     SumIndexFields = Quantity, "Outstanding Amount", "Outstanding Quantity", "Outstanding Qty. (Base)", "Net Outstanding Amount (LCY)";
    // }
    // key(Key16; "No.", "Variant Code", "Location Code", "Shipment Date", Type, "Latest Shipment Date")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Outstanding Qty. (Base)";
    // }
    // key(Key17; "Document No.", "No.", "Variant Code", "Location Code", "Shipment Date", "Latest Shipment Date", "Unit Price", "Suggested Retail Price", "Line Discount %", Type)
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = Quantity;
    // }
    // key(Key18; "No.", "Order Type (variable)", "Completely Shipped", Status, "Block Order", Type, Priority, "Order Date")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key19; "Document Type", "Sell-to Customer No.", Type, "Shipment Date", "Order Date")
    // {
    //     MaintainSIFTIndex = false;
    //     MaintainSQLIndex = false;
    //     SumIndexFields = "Outstanding Amount (LCY)", "Amount (LCY)", "Net Outstanding Amount (LCY)";
    // }
    // key(Key20; "Document Type", Type, "No.", "Shipment Date", "Size Run", Colour, "Document No.", "Location Code", Size, "Sell-to Customer No.")
    // {
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "No.", "Size Run", Colour, "Document No.", "Location Code", Size, "Sell-to Customer No.", "Shipment Date", "Document Type", Type;
    // }
    // key(Key21; "Document Type", Type, "No.", "Size Run", Colour, "Shipment Date", "Document No.", "Sell-to Customer No.")
    // {
    //     MaintainSIFTIndex = false;
    //     MaintainSQLIndex = false;
    // }
    // key(Key22; "Location Code", "Item Category Code", Brand, "Document Type", Type, "No.", "Sell-to Customer No.", "Shipment Date")
    // {
    //     MaintainSIFTIndex = false;
    //     MaintainSQLIndex = false;
    //     SumIndexFields = "Net Outstanding Amount (LCY)", "Outstanding Qty. (Base)";
    // }
    // key(Key23; "Document Type", "Document No.", "EAN-Code")
    // {
    //     MaintainSIFTIndex = false;
    //     SQLIndex = "EAN-Code", "Document No.", "Document Type";
    // }
    // key(Key24; "Sell-to Customer No.", Type, "Shipment Date", "Order Date", "Document Type")
    // {
    //     SumIndexFields = "Outstanding Quantity", "Shipped Not Invoiced", "Net Outstanding Amount", "Quantity Shipped", "Net Outstanding Amount (LCY)";
    // }
    // key(Key25; "Attached to Line No.", "Line No.")
    // {
    // }
    // key(Key26; "Recalculate Invoice Disc.")
    // {
    // }
    // key(Key27; "Qty. Shipped Not Invoiced")
    // {
    // }
    // key(Key28; "Qty. Shipped (Base)")
    // {
    // }
    // key(Key29; "Shipment Date", "Outstanding Quantity")
    // {
    // }

    fields
    {
        field(5079202; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(5079204; "Ident Numbers Type"; Option)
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
                        // beterna CLI 06.12.18...
                        // GetItem();
                        // TESTFIELD("Ident Numbers Type",Item."Ident Numbers Type");
                        GetItem(Item_LT);
                        TestField("Ident Numbers Type", Item_LT."Ident Numbers Type");
                        // ...beterna CLI 06.12.18
                    end else
                        if "Item Category Code" <> '' then begin
                            ItemCat_LT.Get("Item Category Code");
                            TestField("Ident Numbers Type", ItemCat_LT."Def. Ident No. Type");
                        end;
            end;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "Size Runs Total";

            trigger OnValidate()
            var
                SalesLineFunctions_LC: Codeunit "Sales Line Functions";
            begin
                SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Size Run"));
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                SalesLineFunctions_LC: Codeunit "Sales Line Functions";
            begin
                SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Size));
            end;
        }
        field(5079214; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 14.10.15';
            TableRelation = "Statistic Colour";
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 14.10.15 Code10 => Code35';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) Colour;

            trigger OnValidate()
            var
                SalesLineFunctions_LC: Codeunit "Sales Line Functions";
            begin
                SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Colour));
            end;
        }
        field(5079217; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "Lot Header"."Lot Code" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                SalesLineFunctions_LC: Codeunit "Sales Line Functions";
                LotCodeChangeNotAllowedErr: Label 'Changing Lot Code is not allowed.';
            begin
                if "Lot Code" <> '' then begin
                    TestField(Type, Type::Item);
                    TestField("No.");
                end;
                if (xRec."Lot Code" <> '') and ("Lot Code" = '') then begin
                    "Lot Quantity" := 0;
                    "Lot Quantity (Base)" := 0;
                    SalesLineFunctions_LC.RemoveLotCode_FN(Rec);
                end;

                if "Lot Code" <> '' then
                    if Size = '' then
                        SalesLineFunctions_LC.ExplodeLot_FN(Rec)
                    else
                        Error(LotCodeChangeNotAllowedErr);
            end;
        }
        field(5079218; "Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 0;

            trigger OnValidate()
            var
                SalesLineCopy_LT: Record "Sales Line";
            begin
                // lokale Variable, da sonst der Betrag nicht aktualisiert wird
                SalesLineCopy_LT := Rec;
                SalesLineCopy_LT.Validate(Quantity, "Lot Quantity (Base)" * "Lot Quantity");
                Rec := SalesLineCopy_LT;
            end;
        }
        field(5079219; "Lot Quantity (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) EAN.Code WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) EAN.Code;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record EAN;
                SalesLineBuffer_LT: Record "Sales Line";
                FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
            begin
                TestField(Type, Type::Item);
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
                    EAN_LT.Get("EAN-Code");
                    EAN_LT.TestField("EAN Type", EAN_LT."EAN Type"::"Item Variant");
                    SalesLineBuffer_LT := Rec;
                    Validate("No.", EAN_LT."Item No.");
                    Validate("Variant Code", EAN_LT."Variant Code");

                    "EAN-Code" := SalesLineBuffer_LT."EAN-Code";
                    UpdateUnitPrice(FieldNo("EAN-Code"));
                end;
            end;
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = Season;
        }
        field(5079256; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = Season;
        }
        field(5079265; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            TableRelation = Brand;
        }
        field(5079270; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = Division;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "Main Waregroup";
        }
        field(5079306; "Attached to Item Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Item';
        }
        field(5079310; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
        }
        field(5079315; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
        }
        field(5079351; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "Fashion Dimension 1".Code;
        }
        field(5079352; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "Fashion Dimension 2".Code;
        }
        field(5079353; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "Fashion Dimension 3".Code;
        }
        field(5079354; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "Fashion Dimension 4".Code;
        }
        field(5079355; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "Fashion Dimension 5".Code;
        }
        field(5079356; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "Fashion Dimension 6".Code;
        }
        field(5079357; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "Fashion Dimension 7".Code;
        }
        field(5079358; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "Fashion Dimension 8".Code;
        }
        field(5079359; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "Fashion Dimension 9".Code;
        }
        field(5079360; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "Fashion Dimension 10".Code;
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN PROV';
            TableRelation = Agent;

            trigger OnValidate()
            var
                CommissionMgt_LC: Codeunit "Commission Mgt.";
            begin
                // Fashion PROV
                CommissionMgt_LC.UpdateSalesCommissionLines(FieldName("Agent No."), Rec);
            end;
        }
        field(5079362; "Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
        }
        field(5079363; "Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
        }
        field(5079364; "Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner";
        }
        field(5079365; "Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            Description = 'FN PROV';
            TableRelation = Commission;

            trigger OnValidate()
            var
                CommissionMgt_LC: Codeunit "Commission Mgt.";
            begin
                // Fashion PROV
                CommissionMgt_LC.UpdateSalesCommissionLines(FieldCaption("Commission Code"), Rec);
            end;
        }
        field(5079368; "No. of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Document Commission Line" WHERE(Type = CONST(Sale),
                                                                  "Document Type" = FIELD("Document Type"),
                                                                  "Document No." = FIELD("Document No."),
                                                                  "Document Line No." = FIELD("Line No.")));
            Caption = 'No. of Commission Lines';
            Description = 'FN PROV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079376; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(5079377; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';

            trigger OnValidate()
            // var
            // WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
            // Text001_L: Label 'Sales Line cannot be canceled, because there is an depending Warehouse Shipment Line (%1, Line No. %2).';
            begin
                if Canceled then begin
                    // BEDAV LT 20.04.15 Storno von Restmenge abzüglich WA Menge muss wieder möglich sein!...
                    /*
                    // BEDAV USC 17.11.14...
                    // statt:
                    // CALCFIELDS("Outst. Qty. in Warehouse");
                    // VALIDATE("Canceled Quantity","Canceled Quantity" + "Outstanding Quantity" - "Outst. Qty. in Warehouse");

                    // wenn WA vorhanden, dann darf keine Stornierung möglich sein
                    WarehouseShipmentLine_LT.Reset();
                    WarehouseShipmentLine_LT.SetRange("Source Type",37);
                    WarehouseShipmentLine_LT.SetRange("Source Subtype",1);
                    WarehouseShipmentLine_LT.SetRange("Source No.","Document No.");
                    WarehouseShipmentLine_LT.SetRange("Source Line No.","Line No.");
                    IF WarehouseShipmentLine_LT.FindFirst() THEN
                      Error(Text001_L,WarehouseShipmentLine_LT."No.",WarehouseShipmentLine_LT."Line No.")
                    ELSE
                      // wenn kein WA vorhanden, wird Restmenge storniert
                      VALIDATE("Canceled Quantity","Canceled Quantity" + "Outstanding Quantity");
                    // ...BEDAV USC 17.11.14
                    */

                    CalcFields("Outst. Qty. in Warehouse");
                    Validate("Canceled Quantity", "Canceled Quantity" + "Outstanding Quantity" - "Outst. Qty. in Warehouse");
                    //...BEDAV LT 20.04.15
                end else
                    Validate("Canceled Quantity", 0);

            end;
        }
        field(5079378; "Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
        }
        field(5079379; "Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                SalesLineSave_LT: Record "Sales Line";
                WebshopMgt_LC: Codeunit "Webshop Mgt.";
                SalesLineFunctions_LC: Codeunit "Sales Line Functions";
                DecimalBuffer_L: Decimal;
                InvalidDataErr: Label 'Invalid %1.', Comment = '%1';
            begin
                if ("Canceled Quantity" >= 0) and ("Canceled Quantity" <= ("Outstanding Quantity" + xRec."Canceled Quantity")) then begin
                    DecimalBuffer_L := "Canceled Quantity" - xRec."Canceled Quantity";
                    SalesLineSave_LT := Rec;
                    Validate(Quantity, Quantity - DecimalBuffer_L);
                    Validate("Unit Price", SalesLineSave_LT."Unit Price");
                    Validate("Line Discount %", SalesLineSave_LT."Line Discount %");
                    if "Canceled Quantity" = 0 then begin
                        "Cancel Date" := 0D;
                        Canceled := false;
                        "Cancel Reason Code" := '';
                        "Canceled Amount (LCY)" := 0;
                    end else begin
                        "Cancel Date" := WorkDate();
                        Canceled := true;
                        "Canceled Amount (LCY)" := SalesLineFunctions_LC.CalcCanceledAmountLCY_FN(SalesLineSave_LT);
                    end;
                    // BE.Commerce...
                    Clear(WebshopMgt_LC);
                    WebshopMgt_LC.InsertHistoricalSalesHeaderCancel(Rec);
                    // ...BE.Commerce
                end else
                    Error(InvalidDataErr, FieldCaption("Canceled Quantity"));
            end;
        }
        field(5079380; "Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
        }
        field(5079381; "Qty. to Pack"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                "Qty. to Pack (Base)" := UOMMgt_GC.CalcBaseQty("Qty. to Pack", "Qty. per Unit of Measure");
            end;
        }
        field(5079382; "Qty. to Pack (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5079383; "Outst. Qty. in Warehouse"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Outstanding" WHERE("Source Type" = CONST(37),
                                                                                  "Source Subtype" = CONST("1"),
                                                                                  "Source No." = FIELD("Document No."),
                                                                                  "Source Line No." = FIELD("Line No.")));
            Caption = 'Outst. Qty. in Warehouse';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079384; "Outst. Qty. in Whs. (Base)"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Outstanding (Base)" WHERE("Source Type" = CONST(37),
                                                                                         "Source Subtype" = CONST("1"),
                                                                                         "Source No." = FIELD("Document No."),
                                                                                         "Source Line No." = FIELD("Line No.")));
            Caption = 'Outst. Qty. in Whs. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079385; "Block Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order Quantity';
        }
        field(5079386; "Attached to Block Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            TableRelation = "Sales Line"."Document No." WHERE("Document Type" = CONST(Order));
        }
        field(5079387; "Attached to Block Order Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order Line';
            TableRelation = "Sales Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                           "Document No." = FIELD("Blanket Order No."));
        }
        field(5079388; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "Cancel Reason";
        }
        field(5079389; "Canceled Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
        }
        field(5079390; "Substitute Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order No.';
            Editable = false;
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order),
                                                        "No." = FIELD("Substitute Order No."));
        }
        field(5079391; "Substitute Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order Line No.';
            Editable = false;
        }
        field(5079392; "From Return Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order No.';
            Editable = false;
            TableRelation = "Sales Header" WHERE("Document Type" = CONST("Return Order"),
                                                  "No." = FIELD("From Return Order No."));
        }
        field(5079393; "From Return Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order Line No.';
            Editable = false;
        }
        field(5079394; "Last Modification User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
        }
        field(5079395; "Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(5079396; "Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(5079397; "Price from Sls. Inv. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. No.';
            Editable = false;
            TableRelation = "Sales Invoice Header";
        }
        field(5079398; "Price from Sls. Inv. Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. Line No.';
            Editable = false;
            TableRelation = "Sales Invoice Line"."Line No." WHERE("Document No." = FIELD("Price from Sls. Inv. No."));
        }
        field(5079399; "Net Outstanding Amount"; Decimal)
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
                GetSalesHeader_BETFN();
                Currency2.InitRoundingPrecision();
                if SalesHeader_GT."Currency Code" <> '' then
                    "Net Outstanding Amount (LCY)" :=
                      Round(
                        CurrExchRate_GT.ExchangeAmtFCYToLCY(
                          GetDate_BETFN(), "Currency Code",
                          "Net Outstanding Amount", SalesHeader_GT."Currency Factor"),
                        Currency2."Amount Rounding Precision")
                else
                    "Net Outstanding Amount (LCY)" :=
                      Round("Net Outstanding Amount", Currency2."Amount Rounding Precision");
            end;
        }
        field(5079400; "Net Outstanding Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Editable = false;
        }
        field(5079401; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
        }
        field(5079402; Comment; Boolean)
        {

            CalcFormula = Exist("Sales Comment Line" WHERE("Document Type" = FIELD("Document Type"),
                                                            "No." = FIELD("Document No."),
                                                            "Document Line No." = FIELD("Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079403; "Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(5079404; Status; Enum "Sales Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(5079405; Priority; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        field(5079406; "Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        field(5079407; "Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
        }
        field(5079408; "Inv. Discount Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount (LCY)';
            Editable = false;
        }
        field(5079409; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("Sell-to Customer No."));
        }
        field(5079410; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5079411; "No. 2"; Code[20])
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
                    Validate("No. 2", Item_LT."No. 2");
                    UpdateUnitPrice(FieldNo("No. 2"));
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                SalesLineFunctions_LC: Codeunit "Sales Line Functions";
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("No.", Item_LT."No.");
                        UpdateUnitPrice(FieldNo("No. 2"));
                        if CurrFieldNo = FieldNo("No. 2") then
                            SalesLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5079413; "Discount Amount Gross (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
        }
        field(5079414; "Realized Gross Sales Price (L."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
        }
        field(5079415; "Posted Whs. Shipm. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. No.';
            Description = 'FN für Lieferung BEDAV FD 31.01.17 reaktiviert';
        }
        field(5079416; "Posted Whs. Shipm. Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. Line No.';
            Description = 'FN für Lieferung BEDAV FD 31.01.17 reaktiviert';
        }
        field(5079417; "Return Reason Description"; Text[50])
        {

            CalcFormula = Lookup("Return Reason".Description WHERE(Code = FIELD("Return Reason Code")));
            Caption = 'Return Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079418; "Posted Whse. Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Geb. Warenausgangsnr.';
            Description = 'FN FK BEDAV SF 26.02.16';
        }
        field(5079419; "Post.Whs.Ship.FreightCostLine"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse.Ship.FreigtCost Line No.';
            Description = 'FN FK BEDAV SF 26.02.16';
        }
        field(5232600; "IC Source Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            Description = 'FN IC';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "IC Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232602; "IC Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232603; "IC Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232604; "Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
            Description = 'FN BEDAV TJ 08.02.17';
        }
        field(5407541; "Returned Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Returned Sales Order No.';
            Description = 'FN BE.Commerce';
        }
        field(5407542; "Returned Sales Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Returned Sales Order Line No.';
            Description = 'FN BE.Commerce';
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
        }
        field(5407702; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
        }
        field(5407703; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
        }
        field(5407704; "Source Line No."; Integer)
        {

            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
        field(5407833; "Comp. Prov. Line No."; Integer)
        {

            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
    }

    var
        SalesHeader_GT: Record "Sales Header";
        Currency_GT: Record "Currency";
        CurrExchRate_GT: Record "Currency Exchange Rate";
        UOMMgt_GC: Codeunit "Unit of Measure Management";

    procedure GetSalesHeader_BETFN()
    begin
        // beterna SKe 04.02.2020
        GetSalesHeader(SalesHeader_GT, Currency_GT);
    end;

    procedure GetSalesHeader_BETFN(var OutSalesHeader: Record "Sales Header"; var OutCurrency: Record Currency)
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

}
