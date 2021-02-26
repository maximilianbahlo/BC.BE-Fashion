/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079219 "BET FN Transfer Orders Ext" extends "Transfer Orders"
{
    layout
    {
        addafter("No.")
        {
            field("Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Posting Date.';
            }
        }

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

        modify("In-Transit Code")
        {
            Visible = false;
        }

        addafter("Receipt Date")
        {
            field("Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type.';
                Editable = false;
            }
            field("Source No."; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source No.';
            }
        }
    }
}
