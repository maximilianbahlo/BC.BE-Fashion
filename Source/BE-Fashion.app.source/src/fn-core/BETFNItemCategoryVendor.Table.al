/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079250 "BET FN Item Category Vendor"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Item Category Vendor';
    DataCaptionFields = "Item Category Code";
    DrillDownPageID = "BET FN Item Category Vendor";
    LookupPageID = "BET FN Item Category Vendor";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            NotBlank = true;
            TableRelation = "Item Category";

            trigger OnValidate()
            begin
                if "Item Category Code" <> '' then begin
                    ItemCat_GT.Get("Item Category Code");
                    "Main Waregroup" := ItemCat_GT."BET FN Main Waregroup";
                    Division := ItemCat_GT."BET FN Division";
                end;
            end;
        }
        field(2; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(3; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Sort Field"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sort Field';
        }
        field(6; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            TableRelation = "BET FN Main Waregroup";
        }
        field(7; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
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

