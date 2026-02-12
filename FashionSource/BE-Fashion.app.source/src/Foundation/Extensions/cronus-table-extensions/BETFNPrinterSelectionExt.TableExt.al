/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079297 "BET FN Printer Selection Ext" extends "Printer Selection"
{

    fields
    {
        #region [shipping-agent-label]
        field(5232727; "BET FN Printer Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Printer Path';
        }
        #endregion [shipping-agent-label]
    }
}
