/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407592 "BET FN Quality Check Setup"
{
    //                      alle Posting Group-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'Quality Check Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    LookupPageId = "BET FN Quality Check Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(2; "Quality Check Document Nos."; Code[20])
        {
            Caption = 'Quality Document Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Quality Check Document number-series.';
        }
        field(3; "Quality Check Doc.PostingGroup"; Code[20])
        {
            Caption = 'Quality Check Document Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Quality Check Doc.PostingGroup.';
        }
        field(4; "Disable Quality CheckDoc.Appr."; Boolean)
        {
            Caption = 'Disable Quality Check Doc. Approvement';
            ToolTip = 'Specifies the Disable Quality CheckDoc.Appr.';
        }
        field(5; "Create QS Document by Whs.Rece"; Boolean)
        {
            Caption = 'Create QS Document by Whs.Receipt';
            ToolTip = 'Specifies if Create QS Document by Whs.Rece.';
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

