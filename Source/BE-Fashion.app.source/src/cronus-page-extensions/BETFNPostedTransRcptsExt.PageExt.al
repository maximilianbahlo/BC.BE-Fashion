/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079249 "BET FN Posted Trans Rcpts Ext" extends "Posted Transfer Receipts"
{
    layout
    {
        addafter("Transfer-from Code")
        {
            field("Transfer-from Name"; Rec."Transfer-from Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer-from Name.';
            }
        }

        addafter("Transfer-to Code")
        {
            field("Transfer-to Name"; Rec."Transfer-to Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer-to Name.';
            }
        }
    }
}
