/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
table 5079236 "BET FN Rounded Prices Line"
{
    Caption = 'Rounded Prices Line';
    DataCaptionFields = "Rounded Price Code";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Rounded Price Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Rounded Price Code';
            TableRelation = "BET FN Rounded Prices Header".Code;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; "Price To"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Price To';
        }
        field(5; "Price On Label"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Price On Label';
        }
    }

    keys
    {
        key(Key1; "Rounded Price Code", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Rounded Price Code", "Price To")
        {
        }
        key(Key3; "Rounded Price Code", "Price On Label")
        {
        }
    }

    fieldgroups
    {
    }
}

