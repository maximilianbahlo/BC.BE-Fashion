/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407853 "Gen. Journal Line Ext" extends "Gen. Journal Line"
{

    // Fashion IC
    // beterna KWE 05.08.2019 - "CopyFromPurchHeader", "CopyFromSalesHeader": FN-Code ausgelagert

    fields
    {
        field(5232600; "IC Transaction No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Description = 'FN IC';
            Editable = false;
        }
    }

}
