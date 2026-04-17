table 5581066 "BET FN Package Pre. Setup"
{
    Caption = 'Package Preacquisition Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }

        field(2; "Package Preacquisition Nos."; Code[20])
        {
            Caption = 'Package Preacquisition Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series for Package Preacquisition Nos.';
        }

        field(3; "Whse. Receipt Freight Nos."; Code[20])
        {
            Caption = 'Whse. Receipt Freight Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series for Whse. Receipt Freight Nos.';
        }

        field(4; "Whse. Receipt Package Nos."; Code[20])
        {
            Caption = 'Whse. Receipt Package Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series for Whse. Receipt Package Nos.';
        }

        field(5; "Print Package Label"; Boolean)
        {
            Caption = 'Print Package Label';
            ToolTip = 'Specifies that a package label is always ceated during the scan process.';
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