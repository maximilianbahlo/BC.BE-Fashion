/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079446 "BET FN EDI Season Conversion"
{
    Caption = 'EDI Season Conversion';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN EDI Season Conversion";
    DrillDownPageId = "BET FN EDI Season Conversion";

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            Caption = 'Vendor No. internal';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the internal Vendor No.';
        }
        field(10; "Vendor Season"; Code[35])
        {
            Caption = 'Vendor Season';
            Description = '10 -> 35 USC 02.10.13';
            ToolTip = 'Specifies the Vendor Season.';
        }
        field(12; "Season (internal)"; Code[10])
        {
            Caption = 'Season (internal)';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season (internal).';
        }
        field(320; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No. internal")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(321; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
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