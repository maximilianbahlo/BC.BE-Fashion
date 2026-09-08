/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232670 "BET FN Quality Checksum"
{
    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
    ApplicationArea = All;
    Caption = 'Quality Checks';
    CardPageId = "BET FN Quality Check";
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Quality Check Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("At least one piece is blocked"; Rec."At least one piece is blocked")
                {
                    Visible = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Comments Exists"; Rec."Comments Exists")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Factory No."; Rec."Factory No.")
                {
                    Visible = false;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    Visible = false;
                }
                field("Total Qty. Received"; Rec."Total Qty. Received")
                {
                }
                field("Quality Check Qty."; Rec."Quality Check Qty.")
                {
                }
                field("First Shipment Date"; Rec."First Shipment Date")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending - field will be replaced with System field (29.0)';
                    ObsoleteTag = '26.0';
                }
                field("Withdrawal exists"; Rec."Withdrawal exists")
                {
                    Visible = false;
                }
                field("QM Location Code"; Rec."QM Location Code")
                {
                }
                field("Target Location"; Rec."Target Location")
                {
                }
                field("QM Released (Yes/No)"; Rec."QM Released (Yes/No)")
                {
                }
                field("Transfer Order QM Qty. Created"; Rec."Transfer Order QM Qty. Created")
                {
                    ToolTip = 'Specifies if Transfer Order QM Qty. Created.';
                }
                field(Finished; Rec.Finished)
                {
                }
                field("Quality Check Rating"; Rec."Quality Check Rating")
                {
                }
                field("Quality Check Rating Descr."; Rec."Quality Check Rating Descr.")
                {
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

