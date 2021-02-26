/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232670 "BET FN Quality Checksum"
{
    ApplicationArea = All;
    Caption = 'Quality Checks';
    CardPageID = "BET FN Quality Check";
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Quality Check Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("At least one piece is blocked"; Rec."At least one piece is blocked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if at least one item is blocked.';
                    Visible = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Comments Exists"; Rec."Comments Exists")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if comments exist.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Factory No."; Rec."Factory No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Factory No.';
                    Visible = false;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Factory Name.';
                    Visible = false;
                }
                field("Total Qty. Received"; Rec."Total Qty. Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Qty. Received.';
                }
                field("Quality Check Qty."; Rec."Quality Check Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Qty.';
                }
                field("First Shipment Date"; Rec."First Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Shipment Date.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Withdrawal exists"; Rec."Withdrawal exists")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Withdrawal exists.';
                    Visible = false;
                }
                field("QM Location Code"; Rec."QM Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the QM Location Code.';
                }
                field("Target Location"; Rec."Target Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Location.';
                }
                field("QM Released (Yes/No)"; Rec."QM Released (Yes/No)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if QM Released (Yes/No).';
                }
                field("Transfer Order QM Qty. Created"; Rec."Transfer Order QM Qty. Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Transfer Order QM Qty. Created.';
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
                field("Quality Check Rating"; Rec."Quality Check Rating")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Rating.';
                }
                field("Quality Check Rating Descr."; Rec."Quality Check Rating Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Rating Description.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079202; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

