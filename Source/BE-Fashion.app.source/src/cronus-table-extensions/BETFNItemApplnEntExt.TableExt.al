/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407858 "BET FN Item Appln Ent Ext" extends "Item Application Entry"
{
    // Fashion BEDAV USC 09.10.14 - neues Feld 5079200, für Ausgleichspostennr. bei Umlagerung eines Artikels mit Durchschnittspreisbewertung
    //                            - Key FN Old Entry No.,Cost Application

    fields
    {
        field(5079200; "BET FN Fashion Old Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Old Entry No.';
            TableRelation = "Item Ledger Entry";
        }
    }

    keys
    {
        key("BET FN Key24"; "BET FN Fashion Old Entry No")
        {
        }
        key("BET FN Key25"; "Item Ledger Entry No.", "Inbound Item Entry No.", "Outbound Item Entry No.")
        {
        }
    }
}
