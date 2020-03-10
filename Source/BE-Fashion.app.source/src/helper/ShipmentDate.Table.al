table 5079406 "Shipment Date"
{
    Caption = 'Shipment Date';
    DrillDownPageID = "Shipment Dates";
    LookupPageID = "Shipment Dates";

    fields
    {
        field(1; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(2; "Latest Shipment Date"; Date)
        {
            Caption = 'Latest Shipment Date';
        }
        field(3; "Entry No."; Integer)
        {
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
        ShipmentDate_LT: Record "Shipment Date";
    begin
        if ShipmentDate_LT.FindLast() then
            "Entry No." := ShipmentDate_LT."Entry No." + 1
        else
            "Entry No." := 1;

        TestField("Shipment Date");
        TestField("Latest Shipment Date");
    end;
}

