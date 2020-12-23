/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407552 "BET FN Free Text Attribute"
{
    // [be-commerce]
    // BEDAV SF 16.02.16 FF angepasst Description --> Fieldno

    Caption = 'Free Text Attribute';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Free Text Attributes";
    LookupPageID = "BET FN Free Text Attributes";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(3; "Sort Order"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sort Order';
        }
        field(5; Description; Text[250])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407552),
                                                                 Code = FIELD(Code),
                                                                 "Language Code" = FIELD("Language Filter"),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(5)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Language Filter"; Code[10])
        {

            Caption = 'Language Filter';
            FieldClass = FlowFilter;
            TableRelation = Language.Code;
            ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        DeleteAllQst: Label 'Assigned to %1 Items. Really delete incl. all Asigns?', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by user.';
    begin
        FreeTextAttributeAssigned_LT.Reset();
        FreeTextAttributeAssigned_LT.SetRange("Free Text Attribute Code", Code);

        if not FreeTextAttributeAssigned_LT.IsEmpty() then begin
            if not Confirm(StrSubstNo(DeleteAllQst, Format(FreeTextAttributeAssigned_LT.Count()))) then
                Error(CancelledByUserErr);
            FreeTextAttributeAssigned_LT.DeleteAll(true);
        end;

        WebshopTextMgt_LC.DeleteWebshopDescriptions(Database::"BET FN Free Text Attribute",
                                                    Code,
                                                    '',
                                                    '',
                                                    '');

        WebshopMgt_GC.SetUpdateFreeTextAttribute(Code);
    end;

    trigger OnInsert()
    begin
        WebshopMgt_GC.SetUpdateFreeTextAttribute(Code);
    end;

    trigger OnModify()
    begin
        WebshopMgt_GC.SetUpdateFreeTextAttribute(Code);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
}

