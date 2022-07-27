/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079406 "BET FN Shipment Date"
{
    Caption = 'Shipment Date';
    DrillDownPageID = "BET FN Shipment Dates";
    LookupPageID = "BET FN Shipment Dates";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(2; "Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(3; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Shipment Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        ShipmentDate_LT: Record "BET FN Shipment Date";
    begin
        if ShipmentDate_LT.FindLast() then
            "Entry No." := ShipmentDate_LT."Entry No." + 1
        else
            "Entry No." := 1;

        TestField("Shipment Date");
        TestField("Latest Shipment Date");
    end;
}

