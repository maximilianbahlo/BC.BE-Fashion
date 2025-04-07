/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407862 "BET FN Item Journal Tmplt Ext" extends "Item Journal Template"
{
    //                        - Type - OnValidate() in COD5407645 ausgelagert

    fields
    {
        field(5407530; "BET FN Physical Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory';
        }
    }
}
