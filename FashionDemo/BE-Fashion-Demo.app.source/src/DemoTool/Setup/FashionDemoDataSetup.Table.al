namespace BeTerna.Fashion.Demo.Tool;

table 5594404 "Fashion Demo Data Setup"
{
    Caption = 'Fashion Demo Data Setup';
    Access = Internal;
    DataClassification = SystemMetadata;
    DataPerCompany = true;
    InherentPermissions = X;
    InherentEntitlements = X;

    fields
    {
        field(1; PK; Code[10])
        {
            Caption = 'PK';
            ToolTip = 'Specifies the primary key.';
            NotBlank = true;
        }
        field(2; "Data Creation Type"; Enum "Data Creation Type")
        {
            Caption = 'Data Creation Type';
            ToolTip = 'Specifies the type of data creation.';
            InitValue = Minimal;
        }
        field(3; "Country/Region Code"; Code[10])
        {
            ToolTip = 'Specifies the country/region code for sales transactions.';
            Caption = 'Country/Region Code';
            Editable = false;
        }
        field(4; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the currency code for sales transactions.';
        }
        field(5; "Enforce German Language"; Boolean)
        {
            Caption = 'Enforce German Language';
            ToolTip = 'Specifies whether demo data creation requires German (Germany) as global language.';
            InitValue = true;
        }
        field(6; "Change Default Values"; Boolean)
        {
            Caption = 'Change Default Values';
            ToolTip = 'Specifies whether the Demo Tool changes default values for certain setup tables.';
            InitValue = true;
            AllowInCustomizations = AsReadOnly;
        }
        field(7; "Default Values Applied"; Boolean)
        {
            Caption = 'Default Values Applied';
            ToolTip = 'Specifies whether default values were already applied automatically for this company.';
            Editable = false;
            AllowInCustomizations = AsReadOnly;
        }
    }

    keys
    {
        key(PK; PK)
        {
            Clustered = true;
        }
    }
}