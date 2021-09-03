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
            Caption = 'External documents';
            DataClassification = CustomerContent;
        }
        field(5079203; "BET FN Selected Variants Fltr"; Text[2048])
        {
            Caption = 'Selected variants filter';
            DataClassification = CustomerContent;
        }
        field(5079204; "BET FN Copy Washing Labels"; Boolean)
        {
            Caption = 'Washing Labels';
            DataClassification = CustomerContent;
        }
        field(5079205; "BET FN Copy Model Property"; Boolean)
        {
            Caption = 'Model Property';
            DataClassification = CustomerContent;
        }
        field(5079206; "BET FN Copy Process Chain"; Boolean)
        {
            Caption = 'Process Chain';
            DataClassification = CustomerContent;
        }
        field(5079207; "BET FN Copy Colour Matrix"; Boolean)
        {
            Caption = 'Colour Matrix';
            DataClassification = CustomerContent;
        }
        field(5079208; "BET FN Copy Colour Position"; Boolean)
        {
            Caption = 'Colour Position';
            DataClassification = CustomerContent;
        }
    }
    #endregion [copy-item]
}
