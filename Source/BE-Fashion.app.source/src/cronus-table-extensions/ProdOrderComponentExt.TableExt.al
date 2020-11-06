/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079432 "Prod. Order Component Ext" extends "Prod. Order Component"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen in COD5138726 "Prod. Order Component Function" ausgelagert, Funktionsaufrufe angepasst:
    //                                                 - GetVariant_FN
    //                                                 - GetEANValues_FN
    //                                                 - GetItem_FN
    // beterna KWE 19.08.2019 - Variant Code - OnValidate() in COD5232648 ausgelagert

    fields
    {
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN PDM';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                Item_LT: Record "Item";
                ProdOrderComponentFunction_LC: Codeunit "Prod. Order Component Function";
            begin
                if ("Item No." <> '') then begin
                    ProdOrderComponentFunction_LC.GetItem_FN(Item_LT, Rec);
                    TestField("Ident Numbers Type", Item_LT."Ident Numbers Type");
                end;
            end;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN PDM';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                SizesAssi_LT: Record "Sizes Assigned";
                ProdOrderComponentFunction_LC: Codeunit "Prod. Order Component Function";
            begin
                if "Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate(Size, SizesAssi_LT.Size);
                end;
                ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN PDM';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "Prod. Order Component Function";
            begin
                ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN PDM BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "Prod. Order Component Function";
            begin
                ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN PDM';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "Prod. Order Component Function";
            begin
                if "EAN-Code" <> '' then
                    ProdOrderComponentFunction_LC.GetEANValues_FN("EAN-Code", Rec);
            end;
        }
        field(5138661; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
