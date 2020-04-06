table 5407616 "Param. Brief Info Dynamic"
{
    Caption = 'Parameter Brief Info Dynamic';

    fields
    {
        field(1; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(2; "List ID"; Integer)
        {
            Caption = 'List ID';
            TableRelation = "OLAP - Setup"."List ID";
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(5; "Show Previous Year"; Boolean)
        {
            Caption = 'Show Prev. Year';
        }
        field(6; "Show Quota"; Boolean)
        {
            Caption = 'Quota in %';
        }
        field(7; "Show Quota Prev. Year"; Boolean)
        {
            Caption = 'Show Quota Prev. Year in %';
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
        field(16; Grouping; Text[250])
        {
            Caption = 'Grouping';
        }
        field(17; "Grouping Filter"; Text[250])
        {
            Caption = 'Grouping Filter';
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

