/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079430 "BET FN Type Of Send Document"
{
    Caption = 'Type of Send Document';
    DrillDownPageID = "BET FN Type Of Send Documents";
    LookupPageID = "BET FN Type Of Send Documents";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Beschreibung';
        }
        field(3; "In Package"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In Package';

            trigger OnValidate()
            begin
                TestField(Type, Type::Invoice);
            end;
        }
        field(4; Letter; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Letter';
        }
        field(5; "E-Mail"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'E-Mail';
        }
        field(6; EDI; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI';
        }
        field(7; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Invoice,Cr.Memo';
            OptionMembers = Invoice,"Cr.Memo";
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

    trigger OnInsert()
    begin
        TestField(Code);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

