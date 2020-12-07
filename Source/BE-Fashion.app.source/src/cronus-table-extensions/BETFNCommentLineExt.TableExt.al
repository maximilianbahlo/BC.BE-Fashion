/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407684 "BET FN Comment Line Ext" extends "Comment Line"
{
    // Fashion NOT,WHS
    // 
    // FN NOT Fkt. MultilineTextDialog
    // FN WHS Feld 5079200
    // 
    // beterna USC 17.05.2017 Feld "Table Name" OptionCaption korrigiert, überflüssiges Komma entfernt (#911)

    fields
    {
        modify("No.")
        {
            TableRelation = IF ("Table Name" = CONST("G/L Account")) "G/L Account"
            ELSE
            IF ("Table Name" = CONST(Customer)) Customer
            ELSE
            IF ("Table Name" = CONST(Vendor)) Vendor
            ELSE
            IF ("Table Name" = CONST(Item)) Item
            ELSE
            IF ("Table Name" = CONST(Resource)) Resource
            ELSE
            IF ("Table Name" = CONST(Job)) Job
            ELSE
            IF ("Table Name" = CONST("Resource Group")) "Resource Group"
            ELSE
            IF ("Table Name" = CONST("Bank Account")) "Bank Account"
            ELSE
            IF ("Table Name" = CONST(Campaign)) Campaign
            ELSE
            IF ("Table Name" = CONST("Fixed Asset")) "Fixed Asset"
            ELSE
            IF ("Table Name" = CONST(Insurance)) Insurance
            ELSE
            IF ("Table Name" = CONST("IC Partner")) "IC Partner";
        }
        field(5079200; "BET FN Picking Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Document';
            Description = 'FN WHS';
        }
    }
}
