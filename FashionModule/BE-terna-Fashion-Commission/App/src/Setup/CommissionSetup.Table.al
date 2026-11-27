namespace BeTerna.Fashion.Commission.Setup;

using Microsoft.Foundation.NoSeries;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595068 CommissionSetup
{
    Caption = 'Commission Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;

    fields
    {
        field(1; "Key"; Code[10])
        {
            Caption = 'Key';
            NotBlank = true;
        }
        field(2; "Commission Nos."; Code[20])
        {
            Caption = 'Commission Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Commission No. Series.';
        }
        field(3; "Sales Order Type (variable)"; Code[20])
        {
            Caption = 'Comm. Sales Credit Memo Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(4; "Purch. Order Type (variable)"; Code[20])
        {
            Caption = 'Comm. Purchase Invoice Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(5; "Account Document Nos."; Code[20])
        {
            Caption = 'Comm. Account Document Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Account Document No. Series.';
        }
        field(105; "Line Mgr Ext. Mode"; Enum CommissionLineMgrExtMode)
        {
            Caption = 'Line Mgr Extension Mode';
            ToolTip = 'Specifies whether the Sales/Purchase Commission Line Manager raises legacy integration events (LegacyEvents) or relies purely on the interface implementation (Interface, default for new companies). Switch to Interface once all legacy event subscribers have been migrated. Legacy events are removed in 31.0.';
        }
    }

    keys
    {
        key(Key1; "Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

