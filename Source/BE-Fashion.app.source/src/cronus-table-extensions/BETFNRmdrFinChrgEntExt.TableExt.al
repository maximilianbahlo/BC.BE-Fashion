/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232691 "BET FN Rmdr Fin Chrg Ent Ext" extends "Reminder/Fin. Charge Entry"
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
        field(5079201; "BET FN Canceled By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled by';
            Description = 'FN';
        }
        field(5079202; "BET FN Canceling Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceling Date';
            Description = 'FN';
        }
    }
}
