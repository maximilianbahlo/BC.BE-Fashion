namespace BeTerna.Fashion.Foundation.VisualDocOverview;

table 5232592 "Visual Doc. Buffer"
{
    Access = Public;
    TableType = Temporary;
    AllowInCustomizations = AsReadWrite;
    DataClassification = CustomerContent;
    Extensible = true;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the value of the Entry No. field.';
        }
        field(2; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            ToolTip = 'Specifies the value of the Sequence No. field, which is used for sorting.';
        }
        field(3; "Source SubType"; Integer)
        {
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the value of the Source Subtype field, which is used to identify the source document type.';
        }
        field(4; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the value of the Source No. field.';
        }
        field(5; Image; MediaSet)
        {
            Caption = 'Image';
            ToolTip = 'Specifies the value of the Image field.';
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(7; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the value of the Colour Code field.';
        }
        field(8; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(9; "Colour Description"; Text[100])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the value of the Colour Description field.';
        }
        field(10; "Text"; Text[100])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the value that is used for sorting.';
        }
        field(11; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the value of the Source Type field, which is used to identify the source document type.';
        }
        field(101; "Statistic Colour"; Code[35])
        {
            Caption = 'Statistic Colour';
            ToolTip = 'Specifies the value of the Statistic Colour field.';
        }
        field(102; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the value of the Item Category Code field.';
        }
        field(103; "Main Waregroup Code"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            ToolTip = 'Specifies the value of the Main Waregroup Code field.';
        }
        field(104; "Division Code"; Code[10])
        {
            Caption = 'Division Code';
            ToolTip = 'Specifies the value of the Division Code field.';
        }
        field(105; "Collection Code"; Code[20])
        {
            Caption = 'Collection Code';
            ToolTip = 'Specifies the value of the Collection Code field.';
        }
        field(106; Brand; Code[10])
        {
            Caption = 'Brand';
            ToolTip = 'Specifies the value of the Brand field.';
        }
        field(107; "Shpt./Rcpt. Date"; Date)
        {
            Caption = 'Shpt./Rcpt. Date';
            ToolTip = 'Specifies the shipment / receipt date.';
        }
        field(1001; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            ToolTip = 'Specifies the value of the Quantity (Base) field.';
        }
        field(1002; "Outst. Quantity (Base)"; Decimal)
        {
            Caption = 'Outst. Quantity (Base)';
            ToolTip = 'Specifies the value of the Outst. Quantity (Base) field.';
        }
        field(1003; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the value of the Amount field.';
        }
        field(1004; "Outst. Amount"; Decimal)
        {
            Caption = 'Outst. Amount';
            ToolTip = 'Specifies the value of the Outst. Amount field.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Sequence No.")
        {

        }
    }

    fieldgroups
    {
        fieldgroup(Brick; Image, Text, "Item No.", "Item Description", "Colour Code", "Colour Description", "Quantity (Base)", "Amount") { }
    }
}