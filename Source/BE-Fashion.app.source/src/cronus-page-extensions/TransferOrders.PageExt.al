pageextension 5079219 "Transfer Orders Ext" extends "Transfer Orders"
{
    layout
    {
        addafter("No.")
        {
            field("Posting Date"; "Posting Date")
            {
            }
        }

        addafter("Transfer-from Code")
        {
            field("Transfer-from Name"; "Transfer-from Name")
            {
            }
        }

        addafter("Transfer-to Code")
        {
            field("Transfer-to Name"; "Transfer-to Name")
            {
            }
        }

        modify("In-Transit Code")
        {
            Visible = false;
        }

        addafter("Receipt Date")
        {
            field("Source Type"; "Source Type")
            {
                Editable = false;
            }
            field("Source No."; "Source No.")
            {
            }
        }
    }
}
