/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407592 "BET FN Quality Check Setup"
{
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)
    //                      alle Posting Group-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'Quality Check Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Quality Check Document Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Document Nos.';
            TableRelation = "No. Series";
        }
        field(3; "Quality Check Doc.PostingGroup"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Document Posting Group';
            TableRelation = "Gen. Business Posting Group";
        }
        field(4; "Disable Quality CheckDoc.Appr."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Disable Quality Check Doc. Approvement';
        }
        field(5; "Create QS Document by Whs.Rece"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create QS Document by Whs.Receipt';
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

