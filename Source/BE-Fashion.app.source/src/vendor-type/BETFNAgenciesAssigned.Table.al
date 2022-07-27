/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
table 5407727 "BET FN Agencies Assigned"
{
    // beterna FD 09.03.17  - #867 New object

    Caption = 'Agencies assigned';
    DrillDownPageID = "BET FN Agencies Assigned";
    LookupPageID = "BET FN Agencies Assigned";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(2; "Agency No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            NotBlank = true;
            TableRelation = Vendor WHERE("BET FN Vendor Type" = CONST(Agency));
        }
        field(3; "Agency Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Agency No.")));
            Caption = 'Agency Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; Default; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default';
        }
        field(5; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Agency No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Agency No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Agency No.", "Agency Name", "Vendor No.")
        {
        }
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

