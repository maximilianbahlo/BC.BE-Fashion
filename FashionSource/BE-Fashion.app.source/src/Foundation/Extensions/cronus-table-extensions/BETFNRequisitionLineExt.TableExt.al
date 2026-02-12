/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232692 "BET FN Requisition Line Ext" extends "Requisition Line"
{

    fields
    {
        modify("Custom Sorting Order")
        {
            Caption = 'Custom Sorting Order';
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if ("No." <> '') then begin
                    BETFNGetItem(Item_LT, "No.");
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
            begin
                if ("No." <> '') then begin
                    BETFNGetItem(Item_LT, "No.");
                    TestField("BET FN Ident Nos Type Enum", Item_LT."BET FN Ident Nos Type Enum");
                end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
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
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("No."));
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "Item Identifier".Code where("Item No." = field("No."));
            ValidateTableRelation = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                if "BET FN EAN Code" <> '' then
#pragma warning disable AL0432                
                    RequisitionLineFunctions_LC.GetEANValues_FN("BET FN EAN Code", Rec);
#pragma warning restore AL0432                    
            end;
        }

        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = "Item Identifier".Code where("Item No." = field("No."));
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                BETFNRequisitionLineFuncs: Codeunit "BET FN Requisition Line Funcs";
            begin
                if Rec."BET FN GTIN Code" <> '' then
                    BETFNRequisitionLineFuncs.GetGTINValues(Rec."BET FN GTIN Code", Rec);
            end;
        }
    }

    /// <summary>
    /// BETFNGetItem.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="ItemNo_P">Code[20].</param>
    procedure BETFNGetItem(var Item_PT: Record Item; ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
            Item_PT.Get(ItemNo_P);
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
    end;
}
