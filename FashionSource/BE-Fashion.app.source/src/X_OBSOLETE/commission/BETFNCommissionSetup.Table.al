/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079339 "BET FN Commission Setup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - replaced by table "Commission Setup" in the BE-terna Fashion Commission app, the data is copied on install (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Caption = 'Commission Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    LookupPageId = "BET FN Commission Setup";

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

