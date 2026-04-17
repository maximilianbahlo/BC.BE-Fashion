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
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "In Package"; Boolean)
        {
            Caption = 'In Package';
            ToolTip = 'Specifies if the document should be included in the package.';
            trigger OnValidate()
            begin
                TestField(Type, Type::"Sales Invoice");
            end;
        }
        field(4; Letter; Boolean)
        {
            Caption = 'Letter';
            ToolTip = 'Specifies if the document should be sent as a letter.';
        }
        field(5; "E-Mail"; Boolean)
        {
            Caption = 'Email';
            ToolTip = 'Specifies if the document should be sent as an Email.';
        }
        field(6; EDI; Boolean)
        {
            Caption = 'EDI';
            ToolTip = 'Specifies if the document should be sent as a EDI-Document.';
        }
        field(7; Type; Enum "BET FN Document Delivery Types")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Type.';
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

