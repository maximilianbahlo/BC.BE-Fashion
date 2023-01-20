/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079317 "BET FN Mob Storemanager Setup"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Type of Sorting"; Enum "BET FN Type of Sorting")
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Location Sorting';
        }
        field(10; "Allow Pr. Ship. Lbl Pb./Rest."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Print Shipping Label Pullback/Restacking';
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