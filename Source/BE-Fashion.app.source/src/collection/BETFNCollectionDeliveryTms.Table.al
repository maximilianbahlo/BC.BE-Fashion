/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138711 "BET FN Collection Delivery Tms"
{
    Caption = 'Collection Delivery Terms';
    DrillDownPageId = "BET FN Collection Delivery Tms";
    LookupPageId = "BET FN Collection Delivery Tms";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Collection Code"; Code[20])
        {
            Caption = 'Collection Code';
            TableRelation = "BET FN Collection Header";
        }
        field(2; "First Delivery Date"; Date)
        {
            Caption = 'Delivery Date from:';
        }
        field(4; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(5; "Order Date"; Date)
        {
            Caption = 'Order Date';
        }
        field(6; "Last Delivery Date"; Date)
        {
            Caption = 'Delivery Date to:';
        }
    }

    keys
    {
        key(Key1; "Collection Code", "First Delivery Date")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

