/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079446 "BET FN EDI Season Conversion"
{
    Caption = 'EDI Season Conversion';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No. internal';
            TableRelation = Vendor."No.";
        }
        field(10; "Vendor Season"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Season';
            Description = '10 -> 35 USC 02.10.13';
        }
        field(12; "Season (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season (internal)';
            TableRelation = "BET FN Season";
        }
        field(320; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No. internal")));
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
        key(Key1; "Vendor No. internal", "Vendor Season")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}