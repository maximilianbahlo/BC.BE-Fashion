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
            TableRelation = if ("Table Name" = CONST("G/L Account")) "G/L Account"
            else
            if ("Table Name" = CONST(Customer)) Customer
            else
            if ("Table Name" = CONST(Vendor)) Vendor
            else
            if ("Table Name" = CONST(Item)) Item
            else
            if ("Table Name" = CONST(Resource)) Resource
            else
            if ("Table Name" = CONST(Job)) Job
            else
            if ("Table Name" = CONST("Resource Group")) "Resource Group"
            else
            if ("Table Name" = CONST("Bank Account")) "Bank Account"
            else
            if ("Table Name" = CONST(Campaign)) Campaign
            else
            if ("Table Name" = CONST("Fixed Asset")) "Fixed Asset"
            else
            if ("Table Name" = CONST(Insurance)) Insurance
            else
            if ("Table Name" = CONST("IC Partner")) "IC Partner";
        }
        field(5079200; "BET FN Picking Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Document';
        }
    }
}
