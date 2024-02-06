/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232626 "BET FN Posted Pr Mgt Dtl Lns"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Posted Price Management Detail Lines';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Price Mgt Dtl Ln";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                    Visible = false;
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the current Gross Sales Price (LCY).';
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ToolTip = 'Specifies the Expected Quantity.';
                }
                field("Exp. Inventory Sales Value"; Rec."Exp. Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value for the expected inventory.';
                }
                field("Exp. New Inventory Sales Value"; Rec."Exp. New Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value for the expected new inventory .';
                }
                field("Exp. Reduction Amount"; Rec."Exp. Reduction Amount")
                {
                    ToolTip = 'Specifies the expected reduction amount.';
                }
                field("Inventory Sales Value Price"; Rec."Inventory Sales Value Price")
                {
                    ToolTip = 'Specifies the Inventory Sales Value Price.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the inventory.';
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the new inventory.';
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ToolTip = 'Specifies the Reduction Amount.';
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    ToolTip = 'Specifies the Label Price (LCY).';
                }
                field("New Label Price (LCY)"; Rec."New Label Price (LCY)")
                {
                    ToolTip = 'Specifies the New Label Price (LCY).';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                    Visible = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ToolTip = 'Specifies the Customer Price Group.';
                    Enabled = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AssignedPriceManagementEntries)
            {
                Caption = 'Price Management Entries';
                ToolTip = 'Price Management Entries';
                Image = EntriesList;
                RunObject = page "BET FN Price Mgt Entries";
                RunPageLink = "Document No." = field("Document No."),
                              "Variant Code" = field("Variant Code");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(AssignedPriceManagementEntries_Promoted; AssignedPriceManagementEntries)
                {
                }
            }
        }
    }
}

