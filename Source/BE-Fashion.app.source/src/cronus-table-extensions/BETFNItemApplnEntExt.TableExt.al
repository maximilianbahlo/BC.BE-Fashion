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
        // Alte FN Keys
        // key(Key1; "Entry No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key2; "Inbound Item Entry No.", "Item Ledger Entry No.", "Outbound Item Entry No.", "Cost Application")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key3; "Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application", "Transferred-from Entry No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key4; "Transferred-from Entry No.", "Cost Application")
        // {
        //     Clustered = true;
        //     MaintainSIFTIndex = false;
        // }
        // key(Key5; "Inbound Item Entry No.", "Outbound Item Entry No.", "Cost Application")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key6; "Item Ledger Entry No.", "Output Completely Invd. Date")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key7; "FN Old Entry No.", "Cost Application")
        // {
        // }
        key(Key1; "BET FN Fashion Old Entry No")
        {
        }
    }
}
