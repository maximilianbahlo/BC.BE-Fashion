table 5079430 "Type of Send Document"
{
    Caption = 'Type of Send Document';
    DrillDownPageID = "Type of Send Doucments";
    LookupPageID = "Type of Send Doucments";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Beschreibung';
        }
        field(3; "In Package"; Boolean)
        {
            Caption = 'In Package';

            trigger OnValidate()
            begin
                TestField(Type, Type::Invoice);
            end;
        }
        field(4; Letter; Boolean)
        {
            Caption = 'Letter';
        }
        field(5; "E-Mail"; Boolean)
        {
            Caption = 'E-Mail';
        }
        field(6; EDI; Boolean)
        {
            Caption = 'EDI';
        }
        field(7; Type; Option)
        {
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

