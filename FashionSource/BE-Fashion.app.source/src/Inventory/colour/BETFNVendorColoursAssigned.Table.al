/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079217 "BET FN Vendor Colours Assigned"
{

    Caption = 'Vendor Colours Assigned';
    LookupPageId = "BET FN Vendor Colours Assigned";
    DrillDownPageId = "BET FN Vendor Colours Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Vendor Colour" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item."No.";
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            NotBlank = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                if ColoursAssigned_LT.Get("Item No.", "Colour Code") then
                    "Colour Description" := ColoursAssigned_LT."Colour Description";
            end;
        }
        field(3; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(4; "Vendor Colour Code"; Code[35])
        {
            Caption = 'Vendor Colour Code';
            NotBlank = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Vendor Colour Code.';
            trigger OnValidate()
            var
                VendorColour_LT: Record "BET FN Vendor Colour";
            begin
                if VendorColour_LT.Get("Vendor No.", "Vendor Colour Code") then
                    "Vendor Colour Description" := VendorColour_LT."Vendor Colour Description 2";
            end;
        }
        field(5; "Vendor Colour Description"; Text[50])
        {
            Caption = 'Vendor Colour Description';
            ToolTip = 'Specifies the Vendor Colour Description.';
        }
        field(6; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(7; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

