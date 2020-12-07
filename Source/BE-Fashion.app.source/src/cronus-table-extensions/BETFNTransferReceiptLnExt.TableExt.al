/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232673 "BET FN Transfer Receipt Ln Ext" extends "Transfer Receipt Line"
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
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(5079223; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079224; "BET FN VAT Prod Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group";
        }
        field(5079301; "BET FN New Shortcut Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,New';
            Caption = 'New Shortcut Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(5079302; "BET FN New Shortcut Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,New';
            Caption = 'New Shortcut Dimension 2 Code';
            Description = 'FN BEDAV USC 04.09.14';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(5079303; "BET FN Transit Shc Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,Transit';
            Caption = 'Transit Shortcut Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(5079304; "BET FN Transit Shc Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,Transit';
            Caption = 'Transit Shortcut Dimension 2 Code';
            Description = 'FN BEDAV USC 04.09.14';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(5079305; "BET FN New Dim Set ID"; Integer)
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
        field(5079306; "BET FN Transit Dim Set ID"; Integer)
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
        field(5232650; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';
        }
        field(5232651; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "BET FN Inventory Quantity"; Decimal)
        {

            CalcFormula = Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                "Variant Code" = FIELD("Variant Code"),
                                                                                "Location Code" = FIELD("Transfer-from Code")));
            Caption = 'Inventory Quantiy';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232654; "BET FN Transfer From Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
            Description = 'FN WHS';
        }
        field(5232655; "BET FN Transfer To Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
            Description = 'FN WHS';
        }
        field(5232658; "BET FN General Bus Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'FN BEDAV CZ 22.04.15, beterna USC 13.03.2018 Code10 => Code20';
        }
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407544; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407545; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
    }
}
