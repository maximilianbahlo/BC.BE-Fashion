namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

table 5232594 "NOS Size Key Line"
{
    DataClassification = CustomerContent;
    Caption = 'NOS Size Key Line';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Header No."; Code[20])
        {
            Caption = 'Header No.';
            ToolTip = 'Specifies the number of the NOS size key header.';
            TableRelation = "NOS Size Key Header";
        }
        field(2; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
            ToolTip = 'Specifies the size run code.';
            TableRelation = "BET FN Size Runs Total";
        }
        field(3; Size; Code[10])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the size.';
            TableRelation = "BET FN Sizes Total";
        }
        field(4; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the sequence for sorting.';
        }
        field(10; Percentage; Decimal)
        {
            Caption = 'Percentage';
            ToolTip = 'Specifies the percentage share.';
            DecimalPlaces = 2 : 5;
        }
    }

    keys
    {
        key(PK; "Header No.", "Size Run Code", Size)
        {
            Clustered = true;
            SumIndexFields = Percentage;
        }
        key(Key2; Sequence)
        {
        }
        key(Key3; Percentage)
        {
        }
    }
}
