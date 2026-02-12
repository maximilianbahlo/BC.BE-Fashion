/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407870 "BET FN Phys Invt Order Ln Ext" extends "Phys. Invt. Order Line"
{
    // Fashion [consignment]
    // 
    // 
    // Fashion CZ 31.05.16 Testfield auskommentiert
    //                                                 - GetVariant_FN
    //                                                 - CheckChangeOK_FN
    //                                                 - GetEANValues_FN
    //                                                 - CalcCostAmount_FN
    //                                                 - GetEAN_FN
    //                                                 - Item No. - OnValidate
    //                                                 - Variant Code - OnValidate
    //                                                 - Location Code - OnValidate
    //                                                 - Unit Cost - OnValidate

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                Item: Record Item;
                ItemCat_LT: Record "Item Category";
                IdentNosTypeEnum: Enum "BET FN Identification Nos Type";
            begin
                // Sync old Option field to new Enum field for backward compatibility
#pragma warning disable AL0432
                IdentNosTypeEnum := Enum::"BET FN Identification Nos Type".FromInteger("BET FN Identification Nos Type");
#pragma warning restore AL0432
                "BET FN Ident Nos Type Enum" := IdentNosTypeEnum;

#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
                        Item.Get("Item No.");
#pragma warning disable AL0432
                    TestField("BET FN Identification Nos Type", Item."BET FN Identification Nos Type");
#pragma warning restore AL0432
                end else
                    if "Item Category Code" <> '' then begin
                        ItemCat_LT.Get("Item Category Code");
#pragma warning disable AL0432
                        TestField("BET FN Identification Nos Type", ItemCat_LT."BET FN Def Ident No Type");
#pragma warning restore AL0432
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            var
                Item: Record Item;
                ItemCat_LT: Record "Item Category";
            begin
                // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432

#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
                        Item.Get("Item No.");

                    TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
                end else
                    if "Item Category Code" <> '' then begin
                        ItemCat_LT.Get("Item Category Code");
                        TestField("BET FN Ident Nos Type Enum", ItemCat_LT."BET FN Def Ident Nos Type Enum");
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                PhysInvtOrderLineFunct_LC: Codeunit "BET FN Phys Invt Ord Ln Func";
            begin
                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                PhysInvtOrderLineFunct_LC.VerifyFashionAttributes(Rec, FieldNo("BET FN Size Run"));
                PhysInvtOrderLineFunct_LC.CheckChangeOK_FN(Rec, xRec);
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
                PhysInvtOrderLineFunct_LC: Codeunit "BET FN Phys Invt Ord Ln Func";
            begin
                PhysInvtOrderLineFunct_LC.VerifyFashionAttributes(Rec, FieldNo("BET FN Size"));
                PhysInvtOrderLineFunct_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079208; "BET FN Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount';
        }
        field(5079209; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            TableRelation = Item where("No. 2" = field("BET FN No 2"));
            ToolTip = 'Specifies the No. 2.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                PhysInvtOrderLineFunct_LC: Codeunit "BET FN Phys Invt Ord Ln Func";
            begin
                PhysInvtOrderLineFunct_LC.VerifyFashionAttributes(Rec, FieldNo("BET FN Colour"));
                PhysInvtOrderLineFunct_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN EAN".Code where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                PhysInvtOrderLineFunct_LC: Codeunit "BET FN Phys Invt Ord Ln Func";
            begin
                if "BET FN EAN Code" <> '' then
                    PhysInvtOrderLineFunct_LC.GetGTINValues("BET FN EAN Code", Rec)
                else
                    Validate("Variant Code", '');
            end;
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if ("Item No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if ("Item No." = filter(= '')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';

            trigger OnValidate()
            var
                BETFNPhysInvtOrdLnFunc: Codeunit "BET FN Phys Invt Ord Ln Func";
            begin
                if Rec."BET FN GTIN Code" <> '' then
                    BETFNPhysInvtOrdLnFunc.GetGTINValues(Rec."BET FN GTIN Code", Rec)
                else
                    Validate("Variant Code", '');
            end;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079310; "BET FN Label Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
    }
}
