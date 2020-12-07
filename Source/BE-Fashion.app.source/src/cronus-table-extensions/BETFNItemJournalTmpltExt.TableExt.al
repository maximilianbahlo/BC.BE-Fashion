/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407862 "BET FN Item Journal Tmplt Ext" extends "Item Journal Template"
{
    // Fashion BEDAV USC 18.03.15 - Field 5407530 "Phys. Inventory"
    // beterna KWE 30.08.2019 - "OnValidateType_FN" angelegt
    //                        - Type - OnValidate() in COD5407645 ausgelagert
    // beterna KWE 06.01.2020 - Event aus BC15CU2 übernommen

    fields
    {
        field(5407530; "BET FN Physical Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory';
            Description = 'FN INV';
        }
    }
}
