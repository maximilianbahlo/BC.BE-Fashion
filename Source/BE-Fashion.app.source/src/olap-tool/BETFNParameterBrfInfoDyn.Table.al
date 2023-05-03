/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407616 "BET FN Parameter Brf Info Dyn"
{
    Caption = 'Parameter Brief Info Dynamic';
    DataClassification = CustomerContent;
    Permissions =
        tabledata "BET FN OLAP Setup" = R;
    fields
    {
        field(1; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Request ID';
        }
        field(2; "List ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'List ID';
            TableRelation = "BET FN OLAP Setup"."List ID";
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(4; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(5; "Show Previous Year"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Prev. Year';
        }
        field(6; "Show Quota"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Quota in %';
        }
        field(7; "Show Quota Prev. Year"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Quota Prev. Year in %';
        }
        field(8; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
        field(10; Detail; Enum "BET FN Brief Inf Dyn Param")
        {
            DataClassification = CustomerContent;
            Caption = 'Details';
        }
        field(11; "Detail Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Detail Filter';
        }
        field(12; "Filter 1"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filter 1';
        }
        field(13; "Filter Selection 1"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filter Selection 1';
        }
        field(14; "Filter 2"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filter 2';
        }
        field(15; "Filter Selection 2"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filter Selection 2';
        }
        field(16; Grouping; Enum "BET FN Brief Inf Dyn Param")
        {
            DataClassification = CustomerContent;
            Caption = 'Grouping';
        }
        field(17; "Grouping Filter"; Text[250])
        {
            DataClassification = CustomerContent;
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