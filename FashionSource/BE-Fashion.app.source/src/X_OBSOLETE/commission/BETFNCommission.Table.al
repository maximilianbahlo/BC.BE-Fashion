/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079326 "BET FN Commission"
{
    // [commission]
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - replaced by table "Commission" in the BE-terna Fashion Commission app, the data is copied on install (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Caption = 'Commission';
    LookupPageId = "BET FN Commission List";
    DrillDownPageId = "BET FN Commission List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Commission Line 2" = d;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Type; Option)
        {
            Caption = 'Type';
            InitValue = "Net Turnover";
            OptionCaption = 'Gross Turnover,Net Turnover';
            OptionMembers = "Gross Turnover","Net Turnover";
            ToolTip = 'Specifies the Type.';
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNCommissionLine2: Record "BET FN Commission Line 2";
    begin
        BETFNCommissionLine2.SetRange("Commission Code", Code);
        BETFNCommissionLine2.DeleteAll();
    end;
}

