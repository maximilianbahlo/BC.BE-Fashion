/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232691 "Reminder/Fin. Charge Entry Ext" extends "Reminder/Fin. Charge Entry"
{
    fields
    {
        //field(5079200; Canceled; Boolean)
        //{
        //    DataClassification = CustomerContent;
        //    Caption = 'Canceled';
        //    Description = 'FN';
        //    InitValue = false;
        //}
        field(5079201; "Canceled by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled by';
            Description = 'FN';
        }
        field(5079202; "Canceling Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceling Date';
            Description = 'FN';
        }
    }
}
