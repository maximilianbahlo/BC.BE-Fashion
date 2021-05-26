/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407822 "BET FN Posted Trans Shpts Ext" extends "Posted Transfer Shipments"
{
    layout
    {
        addafter("Transfer-from Code")
        {
            field("BET FN Transfer-from Name"; Rec."Transfer-from Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer-from Name.';
            }
        }

        addafter("Transfer-to Code")
        {
            field("BET FN Transfer-to Name"; Rec."Transfer-to Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer-to Name.';
            }
        }
    }
}
