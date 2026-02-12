/// <summary>
/// [program]
/// Modules: 
/// </summary>
table 5079229 "BET FN Programs Assigned"
{
    Caption = 'Programs Assigned';
    DataCaptionFields = "Vendor No.", Brand;
    DrillDownPageId = "BET FN Programs Assigned";
    LookupPageId = "BET FN Programs Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(2; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(3; "Program"; Code[20])
        {
            Caption = 'Program';
            TableRelation = "BET FN Program";
            ToolTip = 'Specifies the Program.';
        }
    }

    keys
    {
        key(Key1; "Vendor No.", Brand, "Program")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

