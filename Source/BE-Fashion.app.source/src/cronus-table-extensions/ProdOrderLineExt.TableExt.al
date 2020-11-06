/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079433 "Prod. Order Line Ext" extends "Prod. Order Line"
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
        field(5079204; "Ident Numbers Type"; Option)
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

                    TestField("Ident Numbers Type", Item."Ident Numbers Type");
                end;
            end;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            Editable = false;
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                SizesAssi_LT: Record "Sizes Assigned";
                ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
            begin
                if "Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate(Size, SizesAssi_LT.Size);
                end;
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
            begin
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
            begin
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
            begin
                if "EAN-Code" <> '' then
                    ProdOrderLineFunctions_LC.GetEANValues_FN("EAN-Code", Rec);
            end;
        }
        field(5138661; "Source Type"; Enum "Prod. Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN PDM';
            Editable = false;
        }
        field(5138662; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN PDM';
            Editable = false;
            TableRelation = IF ("Source Type" = CONST(Item)) Item
            ELSE
            IF ("Source Type" = CONST(Family)) Family
            ELSE
            IF (Status = CONST(Simulated),
                                     "Source Type" = CONST("Sales Header")) "Sales Header"."No." WHERE("Document Type" = CONST(Quote))
            ELSE
            IF (Status = FILTER(Planned ..),
                                              "Source Type" = CONST("Sales Header")) "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5138663; "Source Ref. No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ref. No.';
            Description = 'FN PDM';
            Editable = false;
        }
        field(5138664; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138665; "Colour Description 2"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description 2';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138666; "Quantity to Produce"; Decimal)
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
                if "Quantity to Produce" > Quantity then
                    Error(YouCannotProduceMoreThanErr, Quantity, "Unit of Measure Code");
                if "Quantity to Produce" < "Finished Quantity" then
                    Error(YouCannotProduceLessThanErr, "Finished Quantity", "Unit of Measure Code");
            end;
        }
    }
}
