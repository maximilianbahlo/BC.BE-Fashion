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
            ToolTip = 'Specifies if only colours will be copied.';
        }
        field(5079201; "BET FN Copy Selected Variants"; Boolean)
        {
            Caption = 'Only selected Variants';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the selected variants will be copied.';
        }
        field(5079202; "BET FN Copy Fashion Documents"; Boolean)
        {
            Caption = 'External documents';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the external documents will be copied.';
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
            ToolTip = 'Specifies if the washing labels will be copied.';
        }
        field(5079205; "BET FN Copy Model Property"; Boolean)
        {
            Caption = 'Model Property';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the model properties will be copied.';
        }
        field(5079206; "BET FN Copy Process Chain"; Boolean)
        {
            Caption = 'Process Chain';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the process chain will be copied.';
        }
        field(5079207; "BET FN Copy Colour Matrix"; Boolean)
        {
            Caption = 'Colour Matrix';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the colour matrix will be copied.';
        }
        field(5079208; "BET FN Copy Colour Position"; Boolean)
        {
            Caption = 'Colour Position';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the colour positions will be copied.';
        }
        field(5079209; "BET FN Copy Advanced Texts"; Boolean)
        {
            Caption = 'Advanced Texts';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the advanced texts will be copied.';
        }
        field(5079210; "BET FN Copy Value Add Services"; Boolean)
        {
            Caption = 'Value Added Services';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the value added services will be copied.';
        }
        field(5079211; "BET FN Copy Item References"; Boolean)
        {
            Caption = 'Item References (excl. GTIN)';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadWrite;
            ToolTip = 'Specifies if the item references will be copied without copying the GTINs.';
        }
    }
    #endregion [copy-item]
}
