/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407663 "BET FN Results Net Sales Daily"
{
    // FN CLI 23.02.16 Objekt angelegt

    Caption = 'Results Net Sales Daily';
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
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(4; "Key Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date';
        }
        field(10; "Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Quantity';
        }
        field(11; "Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Cost Amount';
        }
        field(12; "Key Date Sales Quantity CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Sales Quantity CY';
        }
        field(13; "Key Date Sales Quantity PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Sales Quantity PY';
        }
        field(14; "Key Date Net Sales Amount CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Net Sales Amount CY';
        }
        field(15; "Key Date Net Sales Amount PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Net Sales Amount PY';
        }
        field(16; "Key Date Gross Profit CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Gross Profit CY';
        }
        field(17; "Key Date Gross Profit PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Gross Profit PY';
        }
        field(18; "Month Sales Quantity CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Sales Quantity CY';
        }
        field(19; "Month Sales Quantity PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Sales Quantity PY';
        }
        field(20; "Month Net Sales Amount CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Net Sales Amount CY';
        }
        field(21; "Month Net Sales Amount PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Net Sales Amount PY';
        }
        field(22; "Month Gross Profit CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Gross Profit CY';
        }
        field(23; "Month Gross Profit PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Gross Profit PY';
        }
        field(24; "Year Sales Quantity CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Sales Quantity CY';
        }
        field(25; "Year Sales Quantity PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Sales Quantity PY';
        }
        field(26; "Year Net Sales Amount CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Net Sales Amount CY';
        }
        field(27; "Year Net Sales Amount PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Net Sales Amount PY';
        }
        field(28; "Year Gross Profit CY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Gross Profit CY';
        }
        field(29; "Year Gross Profit PY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Gross Profit PY';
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