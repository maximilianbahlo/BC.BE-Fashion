/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407564 "BET FN WS Shipping Agent ID"
{
    // [be-commerce]

    Caption = 'Webshop Shipping Agent ID';
    DataCaptionFields = "Shipping Method ID", "Country/Region Code";
    DrillDownPageID = "BET FN WS Shipping Agent IDs";
    LookupPageID = "BET FN WS Shipping Agent IDs";

    fields
    {
        field(1; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel";
        }
        field(2; "Shipping Method ID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Method ID';
            NotBlank = true;
        }
        field(3; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
        }
        field(4; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(5; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
    }

    keys
    {
        key(Key1; "Webshop Channel Code", "Shipping Method ID", "Country/Region Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

