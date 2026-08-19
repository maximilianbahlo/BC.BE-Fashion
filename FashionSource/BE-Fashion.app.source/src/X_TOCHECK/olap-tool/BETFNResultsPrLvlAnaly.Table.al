/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407661 "BET FN Results Pr Lvl Analy"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Results Price Level Analysis';
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(3; "Key Date"; Date)
        {
            Caption = 'Key Date';
        }
        field(4; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
        }
        field(5; "Item Category"; Code[20])
        {
            Caption = 'Item Category';
        }
        field(6; "Price Class"; Code[10])
        {
            Caption = 'Price Class';
        }
        field(7; "Price Area"; Integer)
        {
            Caption = 'Price Area';
        }
        field(10; "From Sales Price Level"; Decimal)
        {
            Caption = 'From Sales Price Level';
        }
        field(11; "To Sales Price Level"; Decimal)
        {
            Caption = 'To Sales Price Level';
        }
        field(12; "Inventory Quantity"; Decimal)
        {
            Caption = 'Inventory Quantity';
        }
        field(13; "Inventory Cost Amount"; Decimal)
        {
            Caption = 'Inventory Cost Amount';
        }
        field(14; "Key Date Sales Quantity"; Decimal)
        {
            Caption = 'Key Date Sales Quantity';
        }
        field(15; "Key Date Sales Gross Amount"; Decimal)
        {
            Caption = 'Key Date Sales Gross Amount';
        }
        field(16; "Key Date Sales Gross Profit"; Decimal)
        {
            Caption = 'Key Date Sales Gross Profit';
        }
        field(17; "Month Sales Quantity"; Decimal)
        {
            Caption = 'Month Sales Quantity';
        }
        field(18; "Month Sales Gross Amount"; Decimal)
        {
            Caption = 'Month Sales Gross Amount';
        }
        field(19; "Month Sales Gross Profit"; Decimal)
        {
            Caption = 'Month Sales Gross Profit';
        }
        field(20; "Year Sales Quantity"; Decimal)
        {
            Caption = 'Year Sales Quantity';
        }
        field(21; "Year Sales Gross Amount"; Decimal)
        {
            Caption = 'Year Sales Gross Amount';
        }
        field(22; "Year Sales Gross Profit"; Decimal)
        {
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