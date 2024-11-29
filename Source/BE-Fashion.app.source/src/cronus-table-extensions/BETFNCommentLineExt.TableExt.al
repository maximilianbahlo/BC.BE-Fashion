/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407684 "BET FN Comment Line Ext" extends "Comment Line"
{
    // Fashion NOT,WHS
    // 
    // FN not Fkt. MultilineTextDialog
    // FN WHS Feld 5079200
    // 
    // beterna USC 17.05.2017 Feld "Table Name" OptionCaption korrigiert, überflüssiges Komma entfernt (#911)

    fields
    {
        modify("No.")
        {
            TableRelation = if ("Table Name" = const("G/L Account")) "G/L Account"
            else
            if ("Table Name" = const(Customer)) Customer
            else
            if ("Table Name" = const(Vendor)) Vendor
            else
            if ("Table Name" = const(Item)) Item
            else
            if ("Table Name" = const(Resource)) Resource
            else
            if ("Table Name" = const(Job)) Job
            else
            if ("Table Name" = const("Resource Group")) "Resource Group"
            else
            if ("Table Name" = const("Bank Account")) "Bank Account"
            else
            if ("Table Name" = const(Campaign)) Campaign
            else
            if ("Table Name" = const("Fixed Asset")) "Fixed Asset"
            else
            if ("Table Name" = const(Insurance)) Insurance
            else
            if ("Table Name" = const("IC Partner")) "IC Partner";
        }
        field(5079200; "BET FN Picking Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Document';
            ToolTip = 'Specifies the Picking Document.';
        }
    }
}
