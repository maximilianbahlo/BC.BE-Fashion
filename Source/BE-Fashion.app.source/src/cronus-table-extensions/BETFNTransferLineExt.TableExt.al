/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079431 "BET FN Transfer Line Ext" extends "Transfer Line"
{
    // [consignment],[nos],WHS
    // 
    // Fashion USC 04.09.14 Vorgabe DIM vom Lagerort holen
    //                      neue Funktionen CreateNewDim_FN, CreateTransitDim_FN, ShowNewDimensions_FN, ShowTransitDimensions_FN
    // 
    // BEDAV FL 29.09.14 Neuer Brutto VK-Preis / Transit Brutto VK-Preis füllen
    // BEDAV LT 30.10.14 Validate Item No. 2 --> GetSingleFashionAttributes_FN
    // BEDAV LT 06.01.15 GetVariant_FN -->CalcGrossSalesPrices_FN
    // USC 08.04.15 neue Felder 5407541..5407545
    // BEDAV CZ 22.04.15 Geschätsbuchungsgruppe aus dem Kopf
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV HW 30.10.15 +Fkt ShowReclasDimensions_FN
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // BEDAV CLI 01.04.16 Ticket 651: Funktion "GetVariant_FN" angepasst
    // BEDAV CLI 24.08.16 Fkt. IsShippedDimChanged erweitert
    // BEDAV TJ 08.02.17 new Field 5232659
    // BEDAV TJ 13.02.17 Fkt. GetIsInnerCompanyPosting
    // beterna USC 29.12.17 #1067 im Validate der "Item No." den Quellcode zur Belegung des "VAT Bus. Posting Gr. (Price)" analog zu T83
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 02.11.2018 #1117 Prüfung ob Artikelerstellung aus Beschreibung heraus erlaubt ist
    // beterna CLI 09.12.2018 - Feld 5707 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen in COD5079406 "Transfer Line Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                             - GetVariant_FN
    //                                             - GetEAN_FN
    //                                             - GetSingleFashionAttributes_FN
    //                                             - ReservationIsDisabled_FN
    //                                             - CreateNewDim_FN
    //                                             - CreateTransitDim_FN
    //                                             - ShowNewDimensions_FN
    //                                             - ShowTransitDimensions_FN
    //                                             - CalcGrossSalesPrices_FN
    //                                             - ShowReclasDimensions_FN
    // beterna CLI 13.08.19 Fkt. ShowReclasDimensions_FN wieder einegfügt --> löschen
    // beterna KWE 22.08.2019 - "GetTransHeader" FN-Code in COD5407872 ausgelagert
    // beterna CLI 23.09.19 Upgrade BC140 CU3 auf CU4:
    //                        - Neue ID für Funktion ShowReclasDimensions_FN (30 > 5079201)
    // beterna KWE 02.01.2020 - Reservierungsfunktionalität auf Cronus zurückgesetzt

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Size Run" <> '' then
                    if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);

                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Transfer Line", xRec, Rec, FieldNo("BET FN Size Run"));

                // Set size run, size and colour or variant code
                TransferLineFunctions_LC.GetVariant_FN(Rec);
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
                TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Size" <> '' then
                    if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);

                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Transfer Line", xRec, Rec, FieldNo("BET FN Size"));

                // Set size run, size and colour or variant code
                TransferLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Colour" <> '' then
                    if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);

                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Transfer Line", xRec, Rec, FieldNo("BET FN Colour"));

                // Set size run, size and colour or variant code
                TransferLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                TransferLineBuffer_LT: Record "Transfer Line";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Transfer Line", xRec, Rec, FieldNo("BET FN EAN Code"));

                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
                    EAN_LT.Get("BET FN EAN Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                TransferLineBuffer_LT := Rec;
                                Validate("Item No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "BET FN EAN Code" := TransferLineBuffer_LT."BET FN EAN Code";
                            end;
                    end;
                end;
            end;
        }
        field(5079223; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079224; "BET FN VAT Prod Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        #region [nos]
        field(5079250; "BET FN From Rplnsht Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Replenishment Doc.-No.';
            Editable = false;
        }
        #endregion [nos]
        field(5079301; "BET FN New Shortcut Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,New';
            Caption = 'New Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "BET FN New Shortcut Dim 1 Code");
            end;
        }
        field(5079302; "BET FN New Shortcut Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,New';
            Caption = 'New Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "BET FN New Shortcut Dim 2 Code");
            end;
        }
        field(5079303; "BET FN Transit Shc Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,Transit';
            Caption = 'Transit Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "BET FN Transit Shc Dim 1 Code");
            end;
        }
        field(5079304; "BET FN Transit Shc Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,Transit';
            Caption = 'Transit Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "BET FN Transit Shc Dim 2 Code");
            end;
        }
        field(5079305; "BET FN New Dim Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'New Dimension Set ID';
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            var
                TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
            begin
                TransferLineFunctions_LC.ShowNewDimensions_FN(Rec, xRec);  // Fashion USC 04.09.14
            end;
        }
        field(5079306; "BET FN Transit Dim Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            var
                TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
            begin
                TransferLineFunctions_LC.ShowTransitDimensions_FN(Rec, xRec);  // Fashion USC 04.09.14
            end;
        }
        field(5232650; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion WHS...
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN Item No 2", Item_LT."No. 2");
                // ...Fashion WHS
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "BET FN Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");

                        if CurrFieldNo = FieldNo("BET FN Item No 2") then
                            TransferLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);

                    end else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion WHS
            end;
        }
        field(5232651; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "BET FN Inventory Quantity"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code"),
                                                                                "Location Code" = field("Transfer-from Code")));
            Caption = 'Inventory Quantiy';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232654; "BET FN Transfer From Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
        }
        field(5232655; "BET FN Transfer To Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
        }
        field(5232656; "BET FN New Gross Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'New Gross Sales Price (LCY)';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the New Gross Sales Price (LCY).';
        }
        field(5232657; "BET FN Transit Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Transit Gross Sales Price (LCY)';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Transfer Gross Sales Price (LCY).';
        }
        field(5232658; "BET FN General Bus Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';

            trigger OnValidate()
            begin
                TestStatusOpen_BETFN(Rec);
            end;
        }
        #region [innercompany-posting]
        field(5232659; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
            ToolTip = 'Specifies if the transfer order will be posted using the "innercompany"-process.';
        }
        #endregion [innercompany-posting]
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(5407544; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(5407545; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Editable = false;
        }
        #region [item-request]
        field(5079200; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the value of the Cancel Reason Code field.';
        }
        #endregion [item-request]

        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
    }

    keys
    {
        key("BET FN Key7"; "Item No.", "Variant Code", "Transfer-to Code", "Derived From Line No.", "Shipment Date")
        {
            IncludedFields = "Outstanding Quantity";
        }
        key("BET FN Key8"; "Document No.", "Item No.", "Variant Code")
        {
        }
        key("BET FN Key9"; "Item No.")
        {
        }
    }

    local procedure TestStatusOpen_BETFN(TransferLine_PT: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        TransferHeader_LT.Get(TransferLine_PT."Document No.");
        TransferHeader_LT.TestStatusOpen();
    end;
}
