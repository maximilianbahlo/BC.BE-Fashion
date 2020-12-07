/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079433 "BET FN Production Order Ln Ext" extends "Prod. Order Line"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 02.08.19 Code-Isolierung: FN-Funktionen in COD5138727 "Prod. Order Line Functions" ausgelagert:
    //                                                 - GetVariant_FN
    //                                                 - CheckChangeOK_FN
    //                                                 - GetEANValues_FN
    // beterna KWE 16.08.2019 - Quantity - OnValidate(), Variant Code - OnValidate() in COD5407652 ausgelagert
    // beterna KWE 19.08.2019 - Item No. - OnValidate() in COD5407652 ausgelagert

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
                        Item.Get("Item No.");

                    TestField("BET FN Identification Nos Type", Item."BET FN Identification Nos Type");
                end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                if "BET FN EAN Code" <> '' then
                    ProdOrderLineFunctions_LC.GetEANValues_FN("BET FN EAN Code", Rec);
            end;
        }
        field(5138661; "BET FN Source Type"; Enum "Prod. Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN PDM';
            Editable = false;
        }
        field(5138662; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN PDM';
            Editable = false;
            TableRelation = IF ("BET FN Source Type" = CONST(Item)) Item
            ELSE
            IF ("BET FN Source Type" = CONST(Family)) Family
            ELSE
            IF (Status = CONST(Simulated),
                                     "BET FN Source Type" = CONST("Sales Header")) "Sales Header"."No." WHERE("Document Type" = CONST(Quote))
            ELSE
            IF (Status = FILTER(Planned ..),
                                              "BET FN Source Type" = CONST("Sales Header")) "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5138663; "BET FN Source Reference No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ref. No.';
            Description = 'FN PDM';
            Editable = false;
        }
        field(5138664; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138665; "BET FN Colour Description 2"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description 2';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138666; "BET FN Quantity To Produce"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity to Produce';
            DecimalPlaces = 0 : 5;
            Description = 'FN PDM';

            trigger OnValidate()
            var
                YouCannotProduceMoreThanErr: Label 'You can not produce more than %1 %2.', Comment = '%1, %2';
                YouCannotProduceLessThanErr: Label 'You cannot produce less than %1 %2, which is already finished.', Comment = '%1, %2';
            begin
                if "BET FN Quantity To Produce" > Quantity then
                    Error(YouCannotProduceMoreThanErr, Quantity, "Unit of Measure Code");
                if "BET FN Quantity To Produce" < "Finished Quantity" then
                    Error(YouCannotProduceLessThanErr, "Finished Quantity", "Unit of Measure Code");
            end;
        }
    }
}
