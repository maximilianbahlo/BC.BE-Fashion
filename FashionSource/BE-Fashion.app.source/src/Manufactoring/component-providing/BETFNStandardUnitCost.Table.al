/// <summary>
/// Table BET FN Standard Unit Cost (ID 5079356).
/// </summary>
table 5079356 "BET FN Standard Unit Cost"
{
    Caption = 'Standard Unit Cost';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Standard Unit Costs";
    DrillDownPageId = "BET FN Standard Unit Costs";
    ObsoleteState = Pending;
    ObsoleteReason = 'This page is not used anymore. Please use "BET FN Std Unit Cost" instead.';
    ObsoleteTag = '25.3';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Standard Unit Cost" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Season,Date';
            OptionMembers = Season,Date;
            ToolTip = 'Specifies the value of the Typ field.';
        }
        field(2; "Season Code"; Code[20])
        {
            Caption = 'Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the value of the Typ field.';
            trigger OnValidate()
            begin
                if "Season Code" <> '' then begin
                    Rec.TestField(Type, Rec.Type::Season);
                    Rec.TestField("Start Date", 0D);
                end;
            end;
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'start date';
            ToolTip = 'Specifies the value of the Typ field.';
            trigger OnValidate()
            begin
                if "Start Date" > 0D then begin
                    Rec.TestField(Type, Rec.Type::Date);
                    Rec.TestField("Season Code", '');
                end;
            end;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            NotBlank = true;
            ToolTip = 'Specifies the value of the Item No. field.';
        }
#pragma warning disable LC0076
        field(5; "Colour Code"; Code[20])
#pragma warning restore LC0076
        {
            Caption = 'Colour Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the value of the Colour field.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Colour Code"));
            end;
        }
        field(6; "Variant Code"; Code[20])
        {
            Caption = 'Variant';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Variant Code field.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Variant Code"));
            end;
        }
        field(10; "Size Run Code"; Code[20])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Size Run Code field.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Size Run Code"));
            end;
        }
        field(11; "Size Code"; Code[20])
        {
            Caption = 'Size';
            TableRelation = if ("Size Run Code" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run Code"))
            else
            if ("Size Run Code" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the value of the Size Code field.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Size Run Code"));
            end;
        }
        field(12; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
            BlankZero = true;
            ToolTip = 'Specifies the value of the Unit Cost (LCY) field.';
        }
    }
    keys
    {
        key(PK; Type, "Season Code", "Start Date", "Item No.", "Colour Code", "Variant Code")
        {
            Clustered = true;
        }
    }

    local procedure VerifyFashionAttributes(CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if "Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [FieldNo("Variant Code")]:
                if "Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Item No.", "Variant Code");
                    if BETFNFeatureKeyMgt.IsPurchasingBlockedEnabled() then
                        ItemVariant_LT.TestField("Purchasing Blocked", false)
                    else
#pragma warning disable AL0432
                        ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
#pragma warning restore AL0432
                    "Size Run Code" := ItemVariant_LT."BET FN Size Run";
                    "Size Code" := ItemVariant_LT."BET FN Size";
                    "Colour Code" := CopyStr(ItemVariant_LT."BET FN Colour", 1, MaxStrLen("Colour Code"));
                end else begin
                    Validate("Size Run Code", '');
                    Validate("Size Code", '');
                    Validate("Colour Code", '');
                end;
            (CalledByFieldNo_P = FieldNo("Size Run Code")) or
            (CalledByFieldNo_P = FieldNo("Size Code")) or
            (CalledByFieldNo_P = FieldNo("Colour Code")):
                if ("Size Run Code" <> '') and
                    ("Size Code" <> '') and
                    ("Colour Code" <> '')
                then begin
                    CheckItemVariantExists(ItemVariant_LT, "Item No.", CopyStr("Size Run Code", 1, 10), CopyStr("Size Code", 1, 10), "Colour Code", true);

                    if ItemVariant_LT.Code <> "Variant Code" then
                        ItemVariant_LT.TestField("Purchasing Blocked", false);

                    Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if "Variant Code" <> '' then
                        Validate("Variant Code", '');
        end;
    end;

    local procedure CheckItemVariantExists(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure CheckTypes(BETFNStandardUnitCost: Record "BET FN Standard Unit Cost")
    var
        BETFNStandardUnitCost2: Record "BET FN Standard Unit Cost";
        CheckTypesErr: Label 'Please use no different types in this setup';
    begin
        BETFNStandardUnitCost2.Reset();
        BETFNStandardUnitCost2.SetFilter(Type, '<>%1', BETFNStandardUnitCost.Type);
        if not BETFNStandardUnitCost2.IsEmpty() then
            Error(CheckTypesErr);

        case Type of
            Type::Date:
                TestField("Start Date");
            Type::Season:
                TestField("Season Code");
        end;
    end;


    trigger OnInsert()
    var
    begin
        CheckTypes(Rec);
    end;

    trigger OnModify()
    var
    begin
        CheckTypes(Rec);
    end;
}