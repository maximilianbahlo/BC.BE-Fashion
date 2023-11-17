/// <summary>
/// 
/// Modules: [document-sending]
/// </summary>
table 5079430 "BET FN Type Of Send Document"
{
    Caption = 'Type of Document Sending';
    DrillDownPageId = "BET FN Type Of Send Documents";
    LookupPageId = "BET FN Type Of Send Documents";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "In Package"; Boolean)
        {
            Caption = 'In Package';

            trigger OnValidate()
            begin
                TestField(Type, Type::"Sales Invoice");
            end;
        }
        field(4; Letter; Boolean)
        {
            Caption = 'Letter';
        }
        field(5; "E-Mail"; Boolean)
        {
            Caption = 'Email';
        }
        field(6; EDI; Boolean)
        {
            Caption = 'EDI';
        }
        field(7; Type; Enum "BET FN Document Delivery Types")
        {
            Caption = 'Document Type';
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

