/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079432 "BET FN Production Ord Comp Ext" extends "Prod. Order Component"
{
    //                                                 - GetVariant_FN
    //                                                 - GetEANValues_FN
    //                                                 - GetItem_FN

    fields
    {
        #region FN PDM
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Enum "BET FN Identification Nos Type" (field 5079206) for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if ("Item No." <> '') then begin
                    ProdOrderComponentFunction_LC.GetItem_FN(Item_LT, Rec);
                    TestField("BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
                end;
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if ("Item No." <> '') then begin
                    ProdOrderComponentFunction_LC.GetItem_FN(Item_LT, Rec);
#pragma warning disable AL0432
                    TestField("BET FN Ident Nos Type Enum", Item_LT."BET FN Ident Nos Type Enum");
#pragma warning restore AL0432
                end;
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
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
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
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
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                ProdOrderComponentFunction_LC: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if "BET FN EAN Code" <> '' then
#pragma warning disable AL0432
                    ProdOrderComponentFunction_LC.GetEANValues_FN("BET FN EAN Code", Rec);
#pragma warning restore AL0432
            end;
        }

        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                BETFNProdOrdCompFunc: Codeunit "BET FN Prod Ord Comp Func";
            begin
                if Rec."BET FN GTIN Code" <> '' then
                    BETFNProdOrdCompFunc.GetGTINValues(Rec."BET FN GTIN Code", Rec);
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
