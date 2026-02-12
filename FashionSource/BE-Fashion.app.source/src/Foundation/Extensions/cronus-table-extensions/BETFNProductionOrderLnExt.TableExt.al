/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079433 "BET FN Production Order Ln Ext" extends "Prod. Order Line"
{
    //                                                 - GetVariant_FN
    //                                                 - CheckChangeOK_FN
    //                                                 - GetEANValues_FN

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Editable = false;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Enum "BET FN Identification Nos Type" (field 5079206) for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                        Item.Get("Item No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                    TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
                end;
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Editable = false;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                        Item.Get("Item No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                    TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
                end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                ProdOrderLineFunctions_LC.GetVariant_FN(Rec);
                ProdOrderLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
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
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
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
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                if "BET FN EAN Code" <> '' then
#pragma warning disable AL0432                
                    ProdOrderLineFunctions_LC.GetEANValues_FN("BET FN EAN Code", Rec);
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
                BETFNProductionOrdLnFuncs: Codeunit "BET FN Production Ord Ln Funcs";
            begin
                if Rec."BET FN GTIN Code" <> '' then
                    BETFNProductionOrdLnFuncs.GetGTINValues(Rec."BET FN GTIN Code", Rec);
            end;
        }
        #region FN PDM
        field(5138661; "BET FN Source Type"; Enum "Prod. Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5138662; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("BET FN Source Type" = const(Item)) Item
            else
            if ("BET FN Source Type" = const(Family)) Family
            else
            if (Status = const(Simulated),
                                     "BET FN Source Type" = const("Sales Header")) "Sales Header"."No." where("Document Type" = const(Quote))
            else
            if (Status = filter(Planned ..),
                                              "BET FN Source Type" = const("Sales Header")) "Sales Header"."No." where("Document Type" = const(Order));
        }
        field(5138663; "BET FN Source Reference No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ref. No.';
            Editable = false;
        }
        field(5138664; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138665; "BET FN Colour Description 2"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138666; "BET FN Quantity To Produce"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity to Produce';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                YouCannotProduceLessThanErr: Label 'You cannot produce less than %1 %2, which is already finished.', Comment = '%1, %2';
                YouCannotProduceMoreThanErr: Label 'You can not produce more than %1 %2.', Comment = '%1, %2';
            begin
                if "BET FN Quantity To Produce" > Quantity then
                    Error(YouCannotProduceMoreThanErr, Quantity, "Unit of Measure Code");
                if "BET FN Quantity To Produce" < "Finished Quantity" then
                    Error(YouCannotProduceLessThanErr, "Finished Quantity", "Unit of Measure Code");
            end;
        }
        #endregion FN PDM
    }
}
