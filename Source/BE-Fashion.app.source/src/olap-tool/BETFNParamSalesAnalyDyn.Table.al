/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407614 "BET FN Param Sales Analy Dyn"
{
    Caption = 'Parameter Sales Analysis Dynamic';
    DataClassification = CustomerContent;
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
        field(5; Top; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Top';
        }
        field(6; "Sort Order"; Enum "BET FN Sort Order")
        {
            DataClassification = CustomerContent;
            Caption = 'Sort Order';
        }
        field(7; "Sort Key"; Enum "BET FN Sales Any Dyn Sort Key")
        {
            DataClassification = CustomerContent;
            Caption = 'Sort Key';
        }
        field(8; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
        field(10; Detail; Enum "BET FN Sales Any Dyn Grouping")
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