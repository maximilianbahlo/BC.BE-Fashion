/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079406 "BET FN Shipment Date"
{
    Caption = 'Shipment Date';
    DrillDownPageId = "BET FN Shipment Dates";
    LookupPageId = "BET FN Shipment Dates";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Shipment Date" = r;

    fields
    {
        field(1; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(2; "Latest Shipment Date"; Date)
        {
            Caption = 'Latest Shipment Date';
            ToolTip = 'Specifies the Latest Shipment Date.';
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

