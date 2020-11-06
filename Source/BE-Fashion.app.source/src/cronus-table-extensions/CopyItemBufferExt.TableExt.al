/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079208 "Copy Item Buffer Ext" extends "Copy Item Buffer"
{

    // [copy-item]

    fields
    {
        field(5079200; "Copy only colours"; Boolean)
        {
            Caption = 'Only assigned Colours';
            DataClassification = CustomerContent;
        }
        field(5079201; "Copy selected variants"; Boolean)
        {
            Caption = 'Only selected Variants';
            DataClassification = CustomerContent;
        }
        field(5079202; "Copy fashion docs"; Boolean)
        {
            Caption = 'Fashion documents';
            DataClassification = CustomerContent;
        }
        field(5079203; "Selected variants filter"; Text[2048])
        {
            Caption = 'Selected variants filter';
            DataClassification = CustomerContent;
        }
    }
}
