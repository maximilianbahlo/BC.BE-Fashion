namespace BeTerna.Fashion.Inventory.Availability.Matrix;

table 5079498 "Availability Parameter"
{
    Caption = 'Availability Parameter';
    DataClassification = CustomerContent;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            ToolTip = 'Specifies the Primary Key.';
            NotBlank = true;
        }
        field(10; "Item No. Filter"; Code[250])
        {
            Caption = 'Item No. Filter';
            ToolTip = 'Specifies the Item No. Filter.';
            FieldClass = FlowFilter;
        }
        field(11; "Item No. 2 Filter"; Code[250])
        {
            Caption = 'Item No. 2 Filter';
            ToolTip = 'Specifies the Item No. 2 Filter.';
            FieldClass = FlowFilter;
        }
        field(12; "Colour Filter"; Code[250])
        {
            Caption = 'Colour Filter';
            ToolTip = 'Specifies the Colour Filter.';
            FieldClass = FlowFilter;
        }
        field(13; "Size Run Filter"; Code[250])
        {
            Caption = 'Size Run Filter';
            ToolTip = 'Specifies the Size Run Filter.';
            FieldClass = FlowFilter;
        }
        field(14; "Location Filter"; Code[250])
        {
            Caption = 'Location Filter';
            ToolTip = 'Specifies the Location Filter.';
            FieldClass = FlowFilter;
        }
        field(100; "Do Not Handle Neg. Avail."; Boolean)
        {
            Caption = 'Do Not Handle Negative Availability';
            ToolTip = 'Specifies if negative availability should be handled.';
        }
        field(101; "Show All Colours"; Boolean)
        {
            Caption = 'All colours (else act. colour season)';
            ToolTip = 'Specifies all colours (else act. colour season).';
        }
        field(102; "Cumulative Availability"; Boolean)
        {
            Caption = 'Cumulative Availability';
            ToolTip = 'Specifies if cumulative availability.';
        }
        field(103; "Use Avail. Apply Entries"; Boolean)
        {
            Caption = 'Use Availability Apply Entries';
            ToolTip = 'Specifies if availability apply entries are used.';
        }
        field(104; "Product Planning Quantity"; Decimal)
        {
            Caption = 'Product Planning Quantity';
            ToolTip = 'Defines the product planning quantity.';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            InitValue = 1000000;
        }

    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
