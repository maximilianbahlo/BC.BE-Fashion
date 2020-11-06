/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232673 "Transfer Receipt Line Ext" extends "Transfer Receipt Line"
{
    // Fashion BE.Commerce (neue Felder 5407541..5407545)
    // Fashion KONSI
    // Fashion WHS
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // FN beterna CLI 21.11.17 keine Änderungen
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 09.12.2018 - Feld 5707 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken
    // beterna KWE 20.08.2019 - Globale Textkonstanten entfernt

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
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = EAN;
            ValidateTableRelation = false;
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
        field(5079301; "New Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,New';
            Caption = 'New Shortcut Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(5079302; "New Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,New';
            Caption = 'New Shortcut Dimension 2 Code';
            Description = 'FN BEDAV USC 04.09.14';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(5079303; "Transit Shortcut Dim. 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,Transit';
            Caption = 'Transit Shortcut Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(5079304; "Transit Shortcut Dim. 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,Transit';
            Caption = 'Transit Shortcut Dimension 2 Code';
            Description = 'FN BEDAV USC 04.09.14';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(5079305; "New Dimension Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'New Dimension Set ID';
            Description = 'FN';
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();  // Fashion USC 04.09.14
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
            begin
                ShowDimensions();  // Fashion USC 04.09.14
            end;
        }
        field(5232650; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';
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
        field(5232658; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'FN BEDAV CZ 22.04.15, beterna USC 13.03.2018 Code10 => Code20';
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
}
