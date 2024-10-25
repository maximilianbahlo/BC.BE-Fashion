/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232670 "BET FN Quality Checksum"
{
    ApplicationArea = All;
    Caption = 'Quality Checks';
    CardPageId = "BET FN Quality Check";
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Quality Check Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("At least one piece is blocked"; Rec."At least one piece is blocked")
                {
                    ToolTip = 'Specifies if at least one item is blocked.';
                    Visible = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Comments Exists"; Rec."Comments Exists")
                {
                    ToolTip = 'Specifies if comments exist.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Factory No."; Rec."Factory No.")
                {
                    ToolTip = 'Specifies the Factory No.';
                    Visible = false;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ToolTip = 'Specifies the Factory Name.';
                    Visible = false;
                }
                field("Total Qty. Received"; Rec."Total Qty. Received")
                {
                    ToolTip = 'Specifies the Total Qty. Received.';
                }
                field("Quality Check Qty."; Rec."Quality Check Qty.")
                {
                    ToolTip = 'Specifies the Quality Check Qty.';
                }
                field("First Shipment Date"; Rec."First Shipment Date")
                {
                    ToolTip = 'Specifies the First Shipment Date.';
                }
#pragma warning disable AL0432
                field("Creation Date"; Rec."Creation Date")
#pragma warning restore AL0432
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Withdrawal exists"; Rec."Withdrawal exists")
                {
                    ToolTip = 'Specifies the Withdrawal exists.';
                    Visible = false;
                }
                field("QM Location Code"; Rec."QM Location Code")
                {
                    ToolTip = 'Specifies the QM Location Code.';
                }
                field("Target Location"; Rec."Target Location")
                {
                    ToolTip = 'Specifies the Target Location.';
                }
                field("QM Released (Yes/No)"; Rec."QM Released (Yes/No)")
                {
                    ToolTip = 'Specifies if QM Released (Yes/No).';
                }
                field("Transfer Order QM Qty. Created"; Rec."Transfer Order QM Qty. Created")
                {
                    ToolTip = 'Specifies if Transfer Order QM Qty. Created.';
                }
                field(Finished; Rec.Finished)
                {
                    ToolTip = 'Specifies if the process is finished.';
                }
                field("Quality Check Rating"; Rec."Quality Check Rating")
                {
                    ToolTip = 'Specifies the Quality Check Rating.';
                }
                field("Quality Check Rating Descr."; Rec."Quality Check Rating Descr.")
                {
                    ToolTip = 'Specifies the Quality Check Rating Description.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079202; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
            }
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

