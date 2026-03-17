pageextension 5079310 "BET FN Item References Ext" extends "Item References"
{
    layout
    {
        addafter("Variant Code")
        {

            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
        }

        addlast(Control1)
        {
            field("BET FN No. Series"; Rec."BET FN No. Series")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addlast(Navigation)
        {
            group("BET FN &GTIN")
            {
                Caption = '&GTIN', Locked = true;

                action("BET FN Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Ledger Entries';
                    ToolTip = 'Show Ledger Entries';
                    Image = LedgerEntries;
                    RunObject = page "BET FN GTIN Remaining Quantity";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Variant Code" = field("Variant Code"),
                                  Open = const(true);
                    RunPageView = sorting("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                    ShortcutKey = 'Ctrl+F7';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                    ObsoleteTag = '27.5';
                }
            }
        }
    }
}