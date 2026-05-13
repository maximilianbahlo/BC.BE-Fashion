/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138711 "BET FN Collection Delivery Tms"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#35451 Pending removal - Not used (30.0)';
    ObsoleteTag = '28.0';
    Caption = 'Collection Delivery Terms';
    DrillDownPageId = "BET FN Collection Delivery Tms";
    LookupPageId = "BET FN Collection Delivery Tms";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            ToolTip = 'Specifies the First Delivery Date.';
        }
        field(4; Blocked; Boolean)
        {
            Caption = 'Blocked';
            ToolTip = 'Specifies if the Delivery Term is blocked.';
        }
        field(5; "Order Date"; Date)
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(6; "Last Delivery Date"; Date)
        {
            Caption = 'Delivery Date to:';
            ToolTip = 'Specifies the Last Delivery Date.';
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

