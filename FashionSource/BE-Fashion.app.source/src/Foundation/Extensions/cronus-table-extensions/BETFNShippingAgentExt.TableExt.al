/// <summary>
/// 
/// Modules: [cronus-table-extensions]
/// </summary>
tableextension 5232679 "BET FN Shipping Agent Ext" extends "Shipping Agent"
{
    // Fashion SAL
    // 

    fields
    {
        field(5079206; "BET FN Resource No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Resource No.';
            TableRelation = Resource;
            ToolTip = 'Specifies the Resource No.';
        }
        #region [shipping-agent-label]
#pragma warning disable AL0432
        field(5079207; "BET FN Interface Type"; Enum "BET FN Shipping Agent")
        {
            DataClassification = CustomerContent;
            Caption = 'Interface Type';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
#pragma warning restore AL0432
        #endregion [shipping-agent-label]
    }
}
