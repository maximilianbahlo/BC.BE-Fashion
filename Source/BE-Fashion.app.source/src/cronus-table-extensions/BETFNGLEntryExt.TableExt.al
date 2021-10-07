/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407855 "BET FN GL Entry Ext" extends "G/L Entry"
{
    fields
    {
        #region [intercompany]
        field(5232600; "BET FN Intercompany Transac No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Editable = false;
        }
        #endregion [intercompany]
    }
    keys
    {
        key("BET FN Key1"; "BET FN Intercompany Transac No")
        {
        }
    }
}
