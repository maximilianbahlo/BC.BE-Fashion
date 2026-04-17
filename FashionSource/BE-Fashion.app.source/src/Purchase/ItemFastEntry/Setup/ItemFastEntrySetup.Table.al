namespace BeTerna.Fashion.Inventory.ItemFastEntry.Setup;
using BeTerna.Fashion.Inventory.ItemFastEntry;


table 5079393 "Item Fast Entry Setup"
{
    Access = Public;
    DataClassification = CustomerContent;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Caption = 'Item Fast Entry Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            Editable = false;
            ToolTip = 'Specifies the unique identifier for the item fast entry setup.';
            NotBlank = true;
        }

        field(10; "Item Fast Entry Item Type"; Enum "Item Fast Entry Item Type")
        {
            Caption = 'Item Fast Entry Item Type';
            ToolTip = 'Specifies the type of item fast entry item.';
        }

        field(11; "Item F. E. GTIN Cr. Type"; Enum "Item Fast Entry GTIN Type")
        {
            Caption = 'Item Fast Entry GTIN Creation Type';
            ToolTip = 'Specifies the GTIN creation type for item fast entry.';
        }

        field(12; "Item F. E. Creation Type"; Enum "Item Fast Entry Creation Type")
        {
            Caption = 'Item Fast Entry Creation Type';
            ToolTip = 'Specifies the creation type for item fast entry.';
        }

        field(13; "Cr. int. GTINs on colour copy"; Boolean)
        {
            Caption = 'Create internal GTINs on colour copy';
            ToolTip = 'Indicates whether to create internal GTINs when copying a colour and the variants of the source colour have internal GTINs.';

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