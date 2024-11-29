/// <summary>
/// [cronus-table-extensions]
/// Modules: [item-desc-sync]
/// </summary>
tableextension 5407865 "BET FN Item Variant Ext" extends "Item Variant"
{

    // WHS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FL 09.02.16 Feld 5232651 -> nur TEMP nutzen
    // BEDAV SF 16.02.16 Modelvariante in Stückliste prüfen
    // BEDAV USC 01.06.16 LookUpPageID auf NAV-Standard-Page 5401 geändert
    // BEDAV USC 01.06.16 Colour Description Text 30 => Text 50
    // beterna TK 30.04.18 #1126 Filter korrigiert
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna CLI 05.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen in COD5138731 "Item Variant Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                                                 - CheckAttribChangeOK_FN
    //                                                                 - CheckAttributHasVariant_FN
    // beterna KWE 16.08.2019 - OnInsert(), OnModify(), OnDelete(), OnRename() in COD5407824 ausgelagert

    fields
    {
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter('')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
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
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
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
            ToolTip = 'Specifies the Sequence Size.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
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
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(5079220; "BET FN Blocked For Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked for Purchase';
            ToolTip = 'Specifies the Blocked for Purchase.';
        }
        field(5079370; "BET FN Inventory"; Decimal)
        {

            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("Item No."),
                                                                  "Variant Code" = field(Code)));
            Caption = 'Inventory';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory.';
        }
        field(5079380; "BET FN Net Weight"; Decimal)
        {

            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Net Weight.';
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
            MinValue = 0;
            ToolTip = 'Specifies the Tara Weight.';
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
            MinValue = 0;
            ToolTip = 'Specifies the Gross Weight.';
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

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5232651; "BET FN Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
        #region [item-desc-sync]
        field(5079209; "BET FN Manual Description"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Description';
            ToolTip = 'Specifies whether the description was changed manually and was not synced from the item.';
        }
        field(5079210; "BET FN Manual Description 2"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Description 2';
            ToolTip = 'Specifies whether the description was changed manually and was not synced from the item.';
        }
        #endregion [item-desc-sync]
    }
    keys
    {

        key("BET FN Key5"; "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size")
        {
        }
        key("BET FN Key6"; "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Sequence", "BET FN Sequence Size")
        {
        }
    }
}
