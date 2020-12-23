/// <summary>
/// [cronus-table-extensions]
/// Modules: [copy-item]
/// </summary>
tableextension 5079208 "BET FN Copy Item Buffer Ext" extends "Copy Item Buffer"
{
    #region [copy-item]
    fields
    {
        field(5079200; "BET FN Copy Only Colours"; Boolean)
        {
            Caption = 'Only assigned Colours';
            DataClassification = CustomerContent;
        }
        field(5079201; "BET FN Copy Selected Variants"; Boolean)
        {
            Caption = 'Only selected Variants';
            DataClassification = CustomerContent;
        }
        field(5079202; "BET FN Copy Fashion Documents"; Boolean)
        {
            Caption = 'Fashion documents';
            DataClassification = CustomerContent;
        }
        field(5079203; "BET FN Selected Variants Fltr"; Text[2048])
        {
            Caption = 'Selected variants filter';
            DataClassification = CustomerContent;
        }
    }
    #endregion [copy-item]
}
