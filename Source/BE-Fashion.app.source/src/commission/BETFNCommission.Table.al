/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079326 "BET FN Commission"
{
    // [commission]

    Caption = 'Commission';
    LookupPageID = "BET FN Commission List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = "Net Turnover";
            OptionCaption = 'Gross Turnover,Net Turnover';
            OptionMembers = "Gross Turnover","Net Turnover";
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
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
    begin
        CommLine_GT.SetRange("Commission Code", Code);
        CommLine_GT.DeleteAll();
    end;

    var
        CommLine_GT: Record "BET FN Commission Line";
}

