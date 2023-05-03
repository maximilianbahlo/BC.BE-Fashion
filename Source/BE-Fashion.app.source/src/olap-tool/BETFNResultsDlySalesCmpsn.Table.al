/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407659 "BET FN Results Dly Sales Cmpsn"
{
    // FN CLI 22.02.16 Objekt angelegt

    Caption = 'Results Daily Sales Comparison';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Rec ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Request ID';
        }
        field(3; "Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(4; "Date CY"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date CY';
        }
        field(10; "Net Sales Amount CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Net Sales Amount CY';
        }
        field(11; "Net Sales Amount PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Net Sales Amount PY';
        }
        field(12; "Sales Gross Profit CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Gross Profit CY';
        }
        field(13; "Sales Gross Profit PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Gross Profit PY';
        }
    }

    keys
    {
        key(Key1; "Rec ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}