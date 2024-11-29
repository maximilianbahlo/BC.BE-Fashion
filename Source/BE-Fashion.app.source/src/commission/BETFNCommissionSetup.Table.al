/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079339 "BET FN Commission Setup"
{
    // beterna USC 05.02.2018 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'Commission Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Key"; Code[10])
        {
            Caption = 'Key';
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

