/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407853 "BET FN General Journal Ln Ext" extends "Gen. Journal Line"
{

    // [intercompany]
    // beterna KWE 05.08.2019 - "CopyFromPurchHeader", "CopyFromSalesHeader": FN-Code ausgelagert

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
        key("BET FN Key2"; "BET FN Intercompany Transac No")
        {

        }
    }

}
