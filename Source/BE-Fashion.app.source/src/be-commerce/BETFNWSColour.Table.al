/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407569 "BET FN WS Colour"
{
    // [be-commerce]
    // 
    // beterna USC 03.07.17 LookupPageID und DrillDownPageID ergänzt (#948)

    Caption = 'Webshop Colour';
    DrillDownPageID = "BET FN WS Colours";
    LookupPageID = "BET FN WS Colours";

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

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407569),
                                                                 Code = FIELD(Code),
                                                                 "Line Type" = CONST("Table ID")));
            Caption = 'Description';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

