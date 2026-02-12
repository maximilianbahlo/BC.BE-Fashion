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
            field("BET FN Transfer-from Name"; Rec."Transfer-from Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transfer-from Name.';
            }
        }

        addafter("Transfer-to Code")
        {
            field("BET FN Transfer-to Name"; Rec."Transfer-to Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transfer-to Name.';
            }
        }
    }

}
