/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407712 "BET FN Item Ledger Entries Ext" extends "Item Ledger Entries"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
            }
            field("BET FN Item Category Code"; Rec."Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
        }
        addafter("Cost Amount (Non-Invtbl.)(ACY)")
        {
            field("BET FN Sales Stock Value"; Rec."BET FN Sales Stock Value")
            {
                ApplicationArea = All;
            }
        }
        addafter("Drop Shipment")
        {
            field("BET FN Is Intercompany Sale"; Rec."BET FN Is Intercompany Sale")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Is Innercompany Posting"; Rec."BET FN Is Innercompany Posting")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addafter("&Value Entries")
        {
            action("BET FN &Sales Value Entries")
            {
                ApplicationArea = All;
                Caption = 'Sales Value Entries';
                ToolTip = 'Sales Value Entries';
                Image = ValueLedger;
                RunObject = page "BET FN Stock Value Entries";
                RunPageLink = "Item Ledger Entry No." = field("Entry No.");
                RunPageView = sorting("Item Ledger Entry No.", Adjustment, "Posting Date");
                ShortcutKey = 'Ctrl+F6';
            }
        }
        addlast("&Application")
        {
            action("BET FN CostTracing")
            {
                ApplicationArea = All;
                Caption = 'Cost Tracing';
                ToolTip = 'Cost Tracing';
                Image = Trace;

                trigger OnAction()
                var
                    ItemCostTracing: Page "BET FN Item Cost Tracing";
                begin
                    ItemCostTracing.Initialize(Rec);
                    ItemCostTracing.RunModal();
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN CostTracing_Promoted"; "BET FN CostTracing")
            {
            }
        }
    }
}
