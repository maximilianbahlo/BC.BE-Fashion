/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
table 5407526 "BET FN Customer Search"
{

    Caption = 'Customer Search';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No.';
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the Name.';
        }
        field(3; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
            ToolTip = 'Specifies the Name 2.';
        }
        field(4; Address; Text[100])
        {
            Caption = 'Address';
            ToolTip = 'Specifies the Address.';
        }
        field(5; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
            ToolTip = 'Specifies the Address 2.';
        }
        field(6; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = "Post Code";
            ToolTip = 'Specifies the Post Code.';
        }
        field(7; City; Text[50])
        {
            Caption = 'City';
            ToolTip = 'Specifies the City.';
        }
        field(8; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Country/Region Code.';
        }
        field(100; "Customer No. Filter"; Code[50])
        {

            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No. Filter.';
        }
        field(101; "Name Filter"; Text[100])
        {

            Caption = 'Name Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Customer Name Filter.';
        }
        field(102; "Address Filter"; Text[100])
        {

            Caption = 'Address Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Customer Address Filter.';
        }
        field(103; "Post Code Filter"; Code[50])
        {

            Caption = 'Post Code Filter';
            FieldClass = FlowFilter;
            TableRelation = "Post Code".Code;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Post Code Filter.';
        }
        field(104; "City Filter"; Text[50])
        {

            Caption = 'City Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the City Filter.';
        }
        field(105; "Country/Region Filter"; Code[20])
        {

            Caption = 'Country/Region Filter';
            FieldClass = FlowFilter;
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Country/Region Filter.';
        }
        field(107; "Season Filter"; Code[20])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Filter.';
        }
        field(108; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. Filter.';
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

