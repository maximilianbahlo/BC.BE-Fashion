/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
table 5407728 "BET FN Factories Assigned"
{

    Caption = 'Factories assigned';
    DrillDownPageId = "BET FN Factories Assigned";
    LookupPageId = "BET FN Factories Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Vendor" = r;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(2; "Factory No."; Code[20])
        {
            Caption = 'Factory No.';
            NotBlank = true;
            TableRelation = Vendor where("BET FN Vendor Type" = const(Factory));
            ToolTip = 'Specifies the Factory No.';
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
            ToolTip = 'Specifies the Factory Name.';
        }
        field(4; Certified; Boolean)
        {
            Caption = 'Certified';
            ToolTip = 'Specifies if the factory is certified.';
        }
        field(5; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(6; Default; Boolean)
        {
            Caption = 'Default';
            ToolTip = 'Specifies default factory.';
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Factory No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Factory No.")
        {
            MaintainSiftIndex = false;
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

