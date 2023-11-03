/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
table 5407728 "BET FN Factories Assigned"
{
    // beterna FD 09.03.17  - #867 New object

    Caption = 'Factories assigned';
    DrillDownPageID = "BET FN Factories Assigned";
    LookupPageID = "BET FN Factories Assigned";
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
        field(2; "Factory No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            NotBlank = true;
            TableRelation = Vendor where("BET FN Vendor Type" = const(Factory));

            trigger OnValidate()
            var
                Factory_LT: Record Vendor;
            begin
                Certified := false;
                if Factory_LT.Get("Factory No.") then
                    Certified := Factory_LT."BET FN Factory Certified";
            end;
        }
        field(3; "Factory Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Factory No.")));
            Caption = 'Factory Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; Certified; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Certified';
        }
        field(5; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; Default; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default';
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Factory No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Factory No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Factory No.", "Factory Name", "Vendor No.")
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

