/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
table 5407727 "BET FN Agencies Assigned"
{

    Caption = 'Agencies assigned';
    DrillDownPageId = "BET FN Agencies Assigned";
    LookupPageId = "BET FN Agencies Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(2; "Agency No."; Code[20])
        {
            Caption = 'Agency No.';
            NotBlank = true;
            TableRelation = Vendor where("BET FN Vendor Type" = const(Agency));
            ToolTip = 'Specifies the Agency No.';
        }
        field(3; "Agency Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Agency No.")));
            Caption = 'Agency Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agency Name.';
        }
        field(4; Default; Boolean)
        {
            Caption = 'Default';
            ToolTip = 'Specifies the default agency.';
        }
        field(5; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Agency No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Agency No.")
        {
            MaintainSiftIndex = false;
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

