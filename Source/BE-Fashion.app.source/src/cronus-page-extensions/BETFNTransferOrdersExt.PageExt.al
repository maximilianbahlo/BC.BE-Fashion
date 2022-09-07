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
            field("BET FN Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Posting Date.';
            }
        }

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

        modify("In-Transit Code")
        {
            Visible = false;
        }

        addafter("Receipt Date")
        {
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Source Type2"; Rec."BET FN Source Type2")
            {
                ToolTip = 'Specifies the Source Type.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source No.';
            }
        }
    }
}
