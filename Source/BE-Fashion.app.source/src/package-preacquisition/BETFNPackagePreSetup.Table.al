table 5581066 "BET FN Package Pre. Setup"
{
    Caption = 'Package Preacquisition Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }

        field(2; "Package Preacquisition Nos."; Code[20])
        {
            Caption = 'Package Preacquisition Nos.';
            TableRelation = "No. Series";
        }

        field(3; "Whse. Receipt Freight Nos."; Code[20])
        {
            Caption = 'Whse. Receipt Freight Nos.';
            TableRelation = "No. Series";
        }

        field(4; "Whse. Receipt Package Nos."; Code[20])
        {
            Caption = 'Whse. Receipt Package Nos.';
            TableRelation = "No. Series";
        }

        field(5; "Print Package Label"; Boolean)
        {
            Caption = 'Print Package Label';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}