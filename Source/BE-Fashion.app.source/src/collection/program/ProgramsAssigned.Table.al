/// <summary>
/// [program]
/// Modules: 
/// </summary>
table 5079229 "Programs Assigned"
{
    Caption = 'Programs Assigned';
    DataCaptionFields = "Vendor No.", Brand;
    DrillDownPageID = "Programs Assigned";
    LookupPageID = "Programs Assigned";

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(2; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = Brand;
        }
        field(3; "Program"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Program';
            TableRelation = Program;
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

