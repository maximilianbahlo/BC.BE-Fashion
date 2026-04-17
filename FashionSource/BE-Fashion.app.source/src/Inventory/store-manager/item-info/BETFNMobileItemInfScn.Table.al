/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079301 "BET FN Mobile Item Inf Scn"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Caption = 'Item Information';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; Barcode; Code[50])
        {
            Caption = 'Barcode';
            ToolTip = 'Specifies the Barcode.';
            NotBlank = true;
        }
    }

    keys
    {
        key(Key1; Barcode)
        {
            Clustered = true;
        }
    }

}