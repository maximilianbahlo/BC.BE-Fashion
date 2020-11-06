/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407711 "Item Journal Batches Ext" extends "Item Journal Batches"
{
    layout
    {
        addafter("Reason Code")
        {
            field("Stockout Warning"; "Stockout Warning")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Stockout Warning is active.';
            }
            field("Location Code"; "Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
            field("Posting Date"; "Posting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Posting Date.';
            }
            field("Inventory To Date"; "Inventory To Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Inventory To Date".';
            }
            field("Document No."; "Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Document No.';
            }
        }
    }
}
