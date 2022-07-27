/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
table 5407526 "BET FN Customer Search"
{
    // BEDAV USC 23.07.14

    Caption = 'Customer Search';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(2; Name; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Name';
        }
        field(3; "Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Name 2';
        }
        field(4; Address; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Address';
        }
        field(5; "Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Address 2';
        }
        field(6; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
            TableRelation = "Post Code";
        }
        field(7; City; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'City';
        }
        field(8; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(100; "Customer No. Filter"; Code[50])
        {

            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Customer;
        }
        field(101; "Name Filter"; Text[100])
        {

            Caption = 'Name Filter';
            FieldClass = FlowFilter;
        }
        field(102; "Address Filter"; Text[100])
        {

            Caption = 'Address Filter';
            FieldClass = FlowFilter;
        }
        field(103; "Post Code Filter"; Code[50])
        {

            Caption = 'Post Code Filter';
            FieldClass = FlowFilter;
            TableRelation = "Post Code".Code;
            ValidateTableRelation = false;
        }
        field(104; "City Filter"; Text[50])
        {

            Caption = 'City Filter';
            FieldClass = FlowFilter;
        }
        field(105; "Country/Region Filter"; Code[20])
        {

            Caption = 'Country/Region Filter';
            FieldClass = FlowFilter;
            TableRelation = "Country/Region";
        }
        field(107; "Season Filter"; Code[20])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(108; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
    }

    keys
    {
        key(Key1; "Customer No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

