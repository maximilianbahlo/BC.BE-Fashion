/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407865 "BET FN Item Variant Ext" extends "Item Variant"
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
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = IF ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            ELSE
            IF ("Item No." = FILTER('')) "BET FN Size Runs Total";

            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
                ChangePropertyNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "BET FN Size Run" <> xRec."BET FN Size Run" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(ChangePropertyNotAllowedErr);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));

            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
                PropertyChangeNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "BET FN Size" <> xRec."BET FN Size" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(PropertyChangeNotAllowedErr);
            end;
        }
        field(5079208; "BET FN Sequence Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence Size';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
                ChangePropertyNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "BET FN Colour" <> xRec."BET FN Colour" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(ChangePropertyNotAllowedErr);
            end;
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN Blocked For Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked for Purchase';
        }
        field(5079370; "BET FN Inventory"; Decimal)
        {

            CalcFormula = Sum("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                  "Variant Code" = FIELD(Code)));
            Caption = 'Inventory';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079380; "BET FN Net Weight"; Decimal)
        {

            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 27.07.18';
            MinValue = 0;

            trigger OnValidate()
            begin
                // beterna MTH 11.06.18...
                if ("BET FN Gross Weight" <> 0) and ("BET FN Tara Weight" = 0) then
                    "BET FN Tara Weight" := "BET FN Gross Weight" - "BET FN Net Weight"
                else
                    "BET FN Gross Weight" := "BET FN Net Weight" + "BET FN Tara Weight";

                if "BET FN Tara Weight" < 0 then
                    "BET FN Tara Weight" := 0;

                if "BET FN Gross Weight" < 0 then
                    "BET FN Gross Weight" := 0;
                // ...beterna MTH 11.06.18
            end;
        }
        field(5079381; "BET FN Tara Weight"; Decimal)
        {

            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 27.07.18';
            MinValue = 0;

            trigger OnValidate()
            begin
                // beterna MTH 27.07.18...
                if ("BET FN Gross Weight" <> 0) and ("BET FN Net Weight" = 0) then
                    "BET FN Net Weight" := "BET FN Gross Weight" - "BET FN Tara Weight"
                else
                    "BET FN Gross Weight" := "BET FN Net Weight" + "BET FN Tara Weight";

                if "BET FN Gross Weight" < 0 then
                    "BET FN Gross Weight" := 0;

                if "BET FN Net Weight" < 0 then
                    "BET FN Net Weight" := 0;
                // ...beterna MTH 27.07.18
            end;
        }
        field(5079382; "BET FN Gross Weight"; Decimal)
        {

            Caption = 'Gross Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 27.07.18';
            MinValue = 0;

            trigger OnValidate()
            begin
                // beterna MTH 27.07.18...
                if ("BET FN Tara Weight" <> 0) and ("BET FN Net Weight" = 0) then
                    "BET FN Net Weight" := "BET FN Gross Weight" - "BET FN Tara Weight"
                else
                    "BET FN Tara Weight" := "BET FN Gross Weight" - "BET FN Net Weight";

                if "BET FN Tara Weight" < 0 then
                    "BET FN Tara Weight" := 0;

                if "BET FN Net Weight" < 0 then
                    "BET FN Net Weight" := 0;
                // ...beterna MTH 27.07.18
            end;
        }
        field(5232650; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 01.06.16 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232651; "BET FN Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
    }
    keys
    {
        key(Key1; "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Sequence", "BET FN Sequence Size")
        {
        }
    }
}
