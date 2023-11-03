/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079432 "BET FN Production Ord Comp Ext" extends "Prod. Order Component"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen in COD5138726 "Prod. Order Component Function" ausgelagert, Funktionsaufrufe angepasst:
    //                                                 - GetVariant_FN
    //                                                 - GetEANValues_FN
    //                                                 - GetItem_FN
    // beterna KWE 19.08.2019 - Variant Code - OnValidate() in COD5232648 ausgelagert

    fields
    {
        #region FN PDM
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                Item_LT: Record "Item";
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if ("Item No." <> '') then begin
                    ProdOrderComponentFunction_LC.GetItem_FN(Item_LT, Rec);
                    TestField("BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
                end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if "BET FN EAN Code" <> '' then
                    ProdOrderComponentFunction_LC.GetEANValues_FN("BET FN EAN Code", Rec);
            end;
        }
        field(5138661; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion FN PDM
    }
}
