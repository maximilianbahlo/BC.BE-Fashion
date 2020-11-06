/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079431 "Transfer Line Ext" extends "Transfer Line"
{
    // Fashion Keys:
    // key(Key5; "Item No.")
    // {
    // }
    // key(Key6; "Document No.", "Item No.", "Variant Code")
    // {
    // }
    // key(Key7; "Item No.", "Variant Code", "Transfer-to Code", "Derived From Line No.", "Shipment Date")
    // {
    //     SumIndexFields = "Outstanding Quantity";
    // }
    // key(Key8; "Transfer-to Code", "Receipt Date", "Item No.", "Variant Code")
    // {
    // }
    // key(Key9; "Transfer-from Code", "Shipment Date", "Item No.", "Variant Code")
    // {
    // }

    // Fashion Keys:  Document No.,Item No.,Variant Code  => Matrix
    //                Item No.,Variant Code,Transfer-to Code,Derived From Line No.,Shipment Date  => NOS
    // 
    // Fashion BC,KONSI,NOS,WHS
    // 
    // Fashion USC 04.09.14 Vorgabe DIM vom Lagerort holen
    //                      neue Funktionen CreateNewDim_FN, CreateTransitDim_FN, ShowNewDimensions_FN, ShowTransitDimensions_FN
    // 
    // BEDAV FL 29.09.14 Neuer Brutto VK-Preis / Transit Brutto VK-Preis füllen
    // BEDAV LT 30.10.14 Validate Item No. 2 --> GetSingleFashionAttributes_FN
    // BEDAV LT 06.01.15 GetVariant_FN -->CalcGrossSalesPrices_FN
    // Fashion BE.Commerce USC 08.04.15 neue Felder 5407541..5407545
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
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "Size Run" <> '' then
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);

                TransferLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if Size <> '' then
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                TransferLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if Colour <> '' then
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);

                TransferLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = EAN;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record EAN;
                TransferLineBuffer_LT: Record "Transfer Line";
                FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
            begin
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
                    EAN_LT.Get("EAN-Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                TransferLineBuffer_LT := Rec;
                                Validate("Item No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "EAN-Code" := TransferLineBuffer_LT."EAN-Code";
                            end;
                    end;
                end;
            end;
        }
        field(5079223; "VAT Bus. Posting Gr. (Price)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079224; "VAT Prod. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group";
        }
        field(5079250; "From Replenishment Doc.-No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Replenishment Doc.-No.';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079301; "New Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,New';
            Caption = 'New Shortcut Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "New Shortcut Dimension 1 Code");
            end;
        }
        field(5079302; "New Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,New';
            Caption = 'New Shortcut Dimension 2 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "New Shortcut Dimension 2 Code");
            end;
        }
        field(5079303; "Transit Shortcut Dim. 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,Transit';
            Caption = 'Transit Shortcut Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Transit Shortcut Dim. 1 Code");
            end;
        }
        field(5079304; "Transit Shortcut Dim. 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,Transit';
            Caption = 'Transit Shortcut Dimension 2 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Transit Shortcut Dim. 2 Code");
            end;
        }
        field(5079305; "New Dimension Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'New Dimension Set ID';
            Description = 'FN';
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            var
                TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
            begin
                TransferLineFunctions_LC.ShowNewDimensions_FN(Rec, xRec);  // Fashion USC 04.09.14
            end;
        }
        field(5079306; "Transit Dimension Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Dimension Set ID';
            Description = 'FN';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            var
                TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
            begin
                TransferLineFunctions_LC.ShowTransitDimensions_FN(Rec, xRec);  // Fashion USC 04.09.14
            end;
        }
        field(5232650; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion WHS...
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
                // ...Fashion WHS
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");

                        if CurrFieldNo = FieldNo("Item No. 2") then
                            TransferLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);

                    end else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion WHS
            end;
        }
        field(5232651; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "Inventory Quantiy"; Decimal)
        {

            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                "Variant Code" = FIELD("Variant Code"),
                                                                                "Location Code" = FIELD("Transfer-from Code")));
            Caption = 'Inventory Quantiy';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232654; "Transfer-from Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
            Description = 'FN WHS';
        }
        field(5232655; "Transfer-to Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
            Description = 'FN WHS';
        }
        field(5232656; "New Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'New Gross Sales Price (LCY)';
            DecimalPlaces = 2 : 2;
            Description = 'FN';
        }
        field(5232657; "Tran. Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Transit Gross Sales Price (LCY)';
            DecimalPlaces = 2 : 2;
            Description = 'FN';
        }
        field(5232658; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'FN BEDAV CZ 22.04.15, beterna USC 13.03.2018 Code10 => Code20';

            trigger OnValidate()
            begin
                TestStatusOpen_BETFN(Rec);
            end;
        }
        field(5232659; "Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
            Description = 'FN BEDAV TJ 08.02.17';
        }
        field(5407541; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407542; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407543; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407544; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407545; "Source Subline No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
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
