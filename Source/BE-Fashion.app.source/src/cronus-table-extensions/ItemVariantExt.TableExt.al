tableextension 5407865 "Item Variant Ext" extends "Item Variant"
{
    // Fashion Keys:  Item No.,Size Run,Size,Colour
    //                Item No.,Colour,Size Run,Sequence Size
    // 
    // Fashion BC,WHS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FL 09.02.16 Feld 5232651 -> nur TEMP nutzen
    // BEDAV SF 16.02.16 Modelvariante in Stückliste prüfen
    // BEDAV USC 01.06.16 LookUpPageID auf NAV-Standard-Page 5401 geändert
    // BEDAV USC 01.06.16 Colour Description Text 30 => Text 50
    // beterna OST 12.01.18 Umbau BE.Commerce auf Events
    // beterna TK 30.04.18 #1126 Filter korrigiert
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna CLI 05.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen in COD5138731 "Item Variant Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                                                 - CheckAttribChangeOK_FN
    //                                                                 - CheckAttributHasVariant_FN
    // beterna KWE 16.08.2019 - OnInsert(), OnModify(), OnDelete(), OnRename() in COD5407824 ausgelagert

    // Alte FN Keys:
    // key(Key4; "Item No.", "Size Run", Size, Colour)
    // {
    // }
    // key(Key5; "Item No.", Colour, "Size Run", "Sequence Size")
    // {
    // }

    fields
    {
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = IF ("Item No." = FILTER(<> '')) "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            ELSE
            IF ("Item No." = FILTER('')) "Size Runs Total";

            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
                ChangePropertyNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "Size Run" <> xRec."Size Run" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(ChangePropertyNotAllowedErr);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
                PropertyChangeNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if Size <> xRec.Size then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(PropertyChangeNotAllowedErr);
            end;
        }
        field(5079208; "Sequence Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence Size';
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
                ChangePropertyNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if Colour <> xRec.Colour then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(ChangePropertyNotAllowedErr);
            end;
        }
        field(5079217; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "Statistic Colour";
        }
        field(5079220; "Blocked for Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked for Purchase';
        }
        field(5079370; Inventory; Decimal)
        {

            CalcFormula = Sum ("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                  "Variant Code" = FIELD(Code)));
            Caption = 'Inventory';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079380; "Net Weight"; Decimal)
        {

            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 27.07.18';
            MinValue = 0;

            trigger OnValidate()
            begin
                // beterna MTH 11.06.18...
                if ("Gross Weight" <> 0) and ("Tara Weight" = 0) then
                    "Tara Weight" := "Gross Weight" - "Net Weight"
                else
                    "Gross Weight" := "Net Weight" + "Tara Weight";

                if "Tara Weight" < 0 then
                    "Tara Weight" := 0;

                if "Gross Weight" < 0 then
                    "Gross Weight" := 0;
                // ...beterna MTH 11.06.18
            end;
        }
        field(5079381; "Tara Weight"; Decimal)
        {

            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 27.07.18';
            MinValue = 0;

            trigger OnValidate()
            begin
                // beterna MTH 27.07.18...
                if ("Gross Weight" <> 0) and ("Net Weight" = 0) then
                    "Net Weight" := "Gross Weight" - "Tara Weight"
                else
                    "Gross Weight" := "Net Weight" + "Tara Weight";

                if "Gross Weight" < 0 then
                    "Gross Weight" := 0;

                if "Net Weight" < 0 then
                    "Net Weight" := 0;
                // ...beterna MTH 27.07.18
            end;
        }
        field(5079382; "Gross Weight"; Decimal)
        {

            Caption = 'Gross Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 27.07.18';
            MinValue = 0;

            trigger OnValidate()
            begin
                // beterna MTH 27.07.18...
                if ("Tara Weight" <> 0) and ("Net Weight" = 0) then
                    "Net Weight" := "Gross Weight" - "Tara Weight"
                else
                    "Tara Weight" := "Gross Weight" - "Net Weight";

                if "Tara Weight" < 0 then
                    "Tara Weight" := 0;

                if "Net Weight" < 0 then
                    "Net Weight" := 0;
                // ...beterna MTH 27.07.18
            end;
        }
        field(5079400; Selected; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Selected';
            Description = 'FN Report 11511';
        }
        field(5232650; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 01.06.16 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232651; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
    }
    keys
    {
        key(Key1; "Size Run", Size, Colour, Sequence, "Sequence Size")
        {
        }
    }
}
