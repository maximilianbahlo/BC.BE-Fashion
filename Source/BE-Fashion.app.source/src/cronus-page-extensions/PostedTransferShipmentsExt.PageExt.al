/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407822 "Posted Transfer Shipments Ext" extends "Posted Transfer Shipments"
{
    layout
    {
        addafter("Transfer-from Code")
        {
            field("Transfer-from Name"; "Transfer-from Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer-from Name.';
            }
        }

        addafter("Transfer-to Code")
        {
            field("Transfer-to Name"; "Transfer-to Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer-to Name.';
            }
        }
    }
}
