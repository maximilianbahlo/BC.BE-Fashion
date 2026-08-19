/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407614 "BET FN Param Sales Analy Dyn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Caption = 'Parameter Sales Analysis Dynamic';
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(2; "List ID"; Integer)
        {
            Caption = 'List ID';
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
        field(6; "Sort Order"; Enum "BET FN Sort Order")
        {
            Caption = 'Sort Order';
        }
        field(7; "Sort Key"; Enum "BET FN Sales Any Dyn Sort Key")
        {
            Caption = 'Sort Key';
        }
        field(8; Processed; Boolean)
        {
            Caption = 'Processed';
        }
        field(10; Detail; Enum "BET FN Sales Any Dyn Grouping")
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