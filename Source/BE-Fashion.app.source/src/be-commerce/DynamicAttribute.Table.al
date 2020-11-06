/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407548 "Dynamic Attribute"
{
    // BE.Commerce
    // 
    // beterna USC 03.07.17 DrillDownPage und LookupPage korrigiert (#948)

    Caption = 'Dynamic Attribute';
    DrillDownPageID = "Dynamic Attributes";
    LookupPageID = "Dynamic Attributes";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {

            CalcFormula = Lookup ("Table Translation".Text WHERE("Table ID" = CONST(5407548),
                                                                 Code = FIELD(Code),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(2)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Filter"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Filter';
        }
        field(4; Show; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show';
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
        DynamicAttributeValue_LT: Record "Dynamic Attribute Value";
        DynamicAttributeValue2_LT: Record "Dynamic Attribute Value";
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
        DeleteAttributeQst: Label 'Realy Delete the Attribute incl. all Values and Item Assigns?';
        CancelledByUserErr: Label 'Canceled by User.';
    begin
        DynamicAttributeValue_LT.Reset();
        DynamicAttributeValue_LT.SetRange("Dynamic Attribute Code", Code);
        if not DynamicAttributeValue_LT.IsEmpty() then begin
            if Confirm(DeleteAttributeQst, false) then begin
                DynamicAttributeValue_LT.FindSet();
                repeat
                    Clear(DynamicAttributeValue2_LT);
                    DynamicAttributeValue2_LT.Get(DynamicAttributeValue_LT."Dynamic Attribute Code", DynamicAttributeValue_LT.Code);
                    DynamicAttributeValue2_LT.SetSkipConfirm(true);
                    DynamicAttributeValue2_LT.Delete(true);
                until DynamicAttributeValue_LT.Next() = 0;

                WebshopTextMgt_LC.DeleteWebshopDescriptions(Database::"Dynamic Attribute",
                                                            Code,
                                                            '',
                                                            '',
                                                            '');
            end else
                Error(CancelledByUserErr)
        end else
            WebshopTextMgt_LC.DeleteWebshopDescriptions(Database::"Dynamic Attribute",
                                                        Code,
                                                        '',
                                                        '',
                                                        '');

        WebshopMgt_GC.SetUpdateDynamicAttribute(Code);
    end;

    trigger OnInsert()
    begin
        WebshopMgt_GC.SetUpdateDynamicAttribute(Code);
    end;

    trigger OnModify()
    begin
        WebshopMgt_GC.SetUpdateDynamicAttribute(Code);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        WebshopMgt_GC: Codeunit "Webshop Mgt.";
}

