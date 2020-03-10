table 5079394 "Contact Selector"
{
    Caption = 'Contact Selector';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(100; "Field 1"; Code[10])
        {
            Caption = 'Field 1';
        }
        field(200; "Name Filter"; Text[30])
        {
            Caption = 'Name Filter';
            FieldClass = FlowFilter;
        }
        field(201; "First Name Filter"; Text[30])
        {
            Caption = 'First Name Filter';
            FieldClass = FlowFilter;
        }
        field(202; "City Filter"; Text[30])
        {
            Caption = 'City Filter';
            FieldClass = FlowFilter;
        }
        field(203; "Street Filter"; Text[30])
        {
            Caption = 'Street Filter';
            FieldClass = FlowFilter;
        }
        field(204; "Post Code Filter"; Text[30])
        {
            Caption = 'Post Code Filter';
            FieldClass = FlowFilter;
            TableRelation = "Post Code".Code;
            ValidateTableRelation = false;
        }
        field(205; "Birth Date Filter"; Date)
        {
            Caption = 'Birth Date Filter';
            FieldClass = FlowFilter;
        }
        field(206; "Customer No. Filter"; Code[20])
        {
            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
        }
        field(207; "Country Filter"; Code[10])
        {
            Caption = 'Country Filter';
            FieldClass = FlowFilter;
            TableRelation = "Country/Region";
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

