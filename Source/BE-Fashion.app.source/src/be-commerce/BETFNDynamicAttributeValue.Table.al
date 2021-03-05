/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407549 "BET FN Dynamic Attribute Value"
{
    // [be-commerce]

    Caption = 'Dynamic Attribute Value';
    DrillDownPageID = "BET FN Dynamic Attribute Vals";
    LookupPageID = "BET FN Dynamic Attribute Vals";

    fields
    {
        field(1; "Dynamic Attribute Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Dynamic Attribute Code';
            NotBlank = true;
            TableRelation = "BET FN Dynamic Attribute";
        }
        field(2; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;

            trigger OnValidate()
            begin
                TestField("Dynamic Attribute Code");
            end;
        }
        field(3; Description; Text[50])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407549),
                                                                 Code = FIELD("Dynamic Attribute Code"),
                                                                 "Code 2" = FIELD(Code),
                                                                 "Language Code" = FIELD("Language Filter"),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(3)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Language Filter"; Code[10])
        {

            Caption = 'Language Filter';
            FieldClass = FlowFilter;
            TableRelation = Language.Code;
            ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1; "Dynamic Attribute Code", "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
        DynamicAttributeAssigned2_LT: Record "BET FN Dynamic Attribute Assgd";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        Delete_L: Boolean;
        DeleteAssignsToItemsQst: Label 'Delete the %1 Assigns to Items?', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
    begin
        DynamicAttributeAssigned_LT.Reset();
        DynamicAttributeAssigned_LT.SetCurrentKey("Webshop Channel Code", "Dynamic Attribute Code", "Dynamic Attribute Value Code");
        DynamicAttributeAssigned_LT.SetRange("Dynamic Attribute Code", "Dynamic Attribute Code");
        DynamicAttributeAssigned_LT.SetRange("Dynamic Attribute Value Code", Code);
        if not DynamicAttributeAssigned_LT.IsEmpty() then begin

            if SkipConfirm_G then begin
                Delete_L := true;
            end else begin
                Delete_L := Confirm(StrSubstNo(DeleteAssignsToItemsQst, DynamicAttributeAssigned_LT.Count()), false);
            end;

            if Delete_L then begin
                DynamicAttributeAssigned_LT.FindSet();
                repeat
                    DynamicAttributeAssigned2_LT.Get(DynamicAttributeAssigned_LT."Item No.",
                                                     DynamicAttributeAssigned_LT."Variant Code",
                                                     DynamicAttributeAssigned_LT."Webshop Channel Code",
                                                     DynamicAttributeAssigned_LT."Dynamic Attribute Code",
                                                     DynamicAttributeAssigned_LT."Dynamic Attribute Value Code");
                    DynamicAttributeAssigned2_LT.Delete(true);
                until DynamicAttributeAssigned_LT.Next() = 0;

                WebshopTextMgt_LC.DeleteWebshopDescriptions(Database::"BET FN Dynamic Attribute Value",
                                                            "Dynamic Attribute Code",
                                                            Code,
                                                            '',
                                                            '');

            end else begin
                Error(CancelledByUserErr);
            end;
        end;
        WebshopMgt_GC.SetUpdateDynamicAttribute("Dynamic Attribute Code");
    end;

    trigger OnInsert()
    begin
        WebshopMgt_GC.SetUpdateDynamicAttribute("Dynamic Attribute Code");
    end;

    trigger OnModify()
    begin
        WebshopMgt_GC.SetUpdateDynamicAttribute("Dynamic Attribute Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        SkipConfirm_G: Boolean;

    [Scope('OnPrem')]
    procedure SetSkipConfirm(SkipConfirm_P: Boolean)
    begin
        SkipConfirm_G := SkipConfirm_P;
    end;
}

