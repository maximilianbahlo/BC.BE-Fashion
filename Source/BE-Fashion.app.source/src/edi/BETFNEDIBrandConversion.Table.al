/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079449 "BET FN EDI Brand Conversion"
{
    Caption = 'EDI Brand Conversion';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
        }
        field(10; "Vendor Brand"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Brand';
        }
        field(12; "Brand (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand (internal)';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Vendor No. internal"));
        }
        field(320; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No. internal")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(321; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'FN EDI';
            TableRelation = "BET FN EDI Partner";
        }
    }

    keys
    {
        key(Key1; "Vendor No. internal", "Vendor Brand")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}