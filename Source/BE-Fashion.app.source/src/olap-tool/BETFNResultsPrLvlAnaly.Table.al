/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407661 "BET FN Results Pr Lvl Analy"
{
    // FN CLI 22.02.16 Objekt angelegt

    Caption = 'Results Price Level Analysis';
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
        field(3; "Key Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date';
        }
        field(4; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
        }
        field(5; "Item Category"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category';
        }
        field(6; "Price Class"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Class';
        }
        field(7; "Price Area"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Area';
        }
        field(10; "From Sales Price Level"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'From Sales Price Level';
        }
        field(11; "To Sales Price Level"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'To Sales Price Level';
        }
        field(12; "Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Quantity';
        }
        field(13; "Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Cost Amount';
        }
        field(14; "Key Date Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Sales Quantity';
        }
        field(15; "Key Date Sales Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Sales Gross Amount';
        }
        field(16; "Key Date Sales Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Key Date Sales Gross Profit';
        }
        field(17; "Month Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Sales Quantity';
        }
        field(18; "Month Sales Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Sales Gross Amount';
        }
        field(19; "Month Sales Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Month Sales Gross Profit';
        }
        field(20; "Year Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Sales Quantity';
        }
        field(21; "Year Sales Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Sales Gross Amount';
        }
        field(22; "Year Sales Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Year Sales Gross Profit';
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