/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138711 "BET FN Collection Delivery Tms"
{
    Caption = 'Collection Delivery Terms';
    DrillDownPageID = "BET FN Collection Delivery Tms";
    LookupPageID = "BET FN Collection Delivery Tms";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Collection Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Code';
            TableRelation = "BET FN Collection Header";
        }
        field(2; "First Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Date from:';
        }
        field(4; Blocked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
        }
        field(5; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(6; "Last Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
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

