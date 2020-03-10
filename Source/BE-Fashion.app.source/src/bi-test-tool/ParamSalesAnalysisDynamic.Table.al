table 5407614 "Param. Sales Analysis Dynamic"
{
    Caption = 'Parameter Sales Analysis Dynamic';

    fields
    {
        field(1; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(2; "List ID"; Integer)
        {
            Caption = 'List ID';
            TableRelation = "Dynamic Attribute Assigned"."Item No.";
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(5; Top; Integer)
        {
            Caption = 'Top';
        }
        field(6; "Sort Order"; Option)
        {
            Caption = 'Sort Order';
            OptionCaption = 'ascending,descending';
            OptionMembers = "ascending","descending";
        }
        field(7; "Sort Key"; Option)
        {
            Caption = 'Sort Key';
            OptionCaption = 'Item No.,Description,Sales Quantity,Sales Value,Inventory Quantity,Inventory Value,Sales Quote,Margin,Inventory Turnover';
            OptionMembers = "Item No.",Description,"Sales Quantity","Sales Value","Inventory Quantity","Inventory Value","Sales Quote",Margin,"Inventory Turnover";
        }
        field(8; Processed; Boolean)
        {
            Caption = 'Processed';
        }
        field(10; Detail; Text[250])
        {
            Caption = 'Details';
        }
        field(11; "Detail Filter"; Text[250])
        {
            Caption = 'Detail Filter';
        }
        field(12; "Filter 1"; Text[250])
        {
            Caption = 'Filter 1';
        }
        field(13; "Filter Selection 1"; Text[250])
        {
            Caption = 'Filter Selection 1';
        }
        field(14; "Filter 2"; Text[250])
        {
            Caption = 'Filter 2';
        }
        field(15; "Filter Selection 2"; Text[250])
        {
            Caption = 'Filter Selection 2';
        }
    }

    keys
    {
        key(Key1; "Request ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

