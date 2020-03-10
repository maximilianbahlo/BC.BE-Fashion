table 5079250 "Item Category Vendor"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Item Category Vendor';
    DataCaptionFields = "Item Category Code";
    DrillDownPageID = "Item Category Vendor";
    LookupPageID = "Item Category Vendor";

    fields
    {
        field(1; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            NotBlank = true;
            TableRelation = "Item Category";

            trigger OnValidate()
            begin
                if "Item Category Code" <> '' then begin
                    ItemCat_GT.Get("Item Category Code");
                    "Main Waregroup" := ItemCat_GT."Main Waregroup";
                    Division := ItemCat_GT.Division;
                end;
            end;
        }
        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(3; "Vendor Name"; Text[50])
        {
            CalcFormula = Lookup (Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Description = '30->50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Sort Field"; Decimal)
        {
            Caption = 'Sort Field';
        }
        field(6; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            TableRelation = "Main Waregroup";
        }
        field(7; Division; Code[10])
        {
            Caption = 'Divison Code';
            TableRelation = Division;
        }
    }

    keys
    {
        key(Key1; "Item Category Code", "Vendor No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Category Code", "Sort Field")
        {
        }
        key(Key3; "Vendor No.", "Sort Field")
        {
        }
        key(Key4; Division, "Sort Field")
        {
        }
        key(Key5; "Main Waregroup", "Sort Field")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ItemCat_GT: Record "Item Category";
}

