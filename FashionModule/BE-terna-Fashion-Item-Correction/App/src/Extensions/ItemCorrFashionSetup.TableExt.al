namespace BeTerna.Fashion.Inventory.ItemCorrection;

tableextension 5594264 "ItemCorr Fashion Setup" extends "BET FN Fashion Setup"
{
    fields
    {
        field(5594262; "Use Item Correction"; Boolean)
        {
            Caption = 'Use Item Correction';
            ToolTip = 'Specifies if item correction is active.';
            DataClassification = SystemMetadata;
            InitValue = true;
        }
    }
}