/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079254 "BET FN Price Mgt Dtl Lns"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Management Detail Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Detail Line";

    layout
    {
        area(Content)
        {
            repeater(Control5079240)
            {
                ShowCaption = false;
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
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ToolTip = 'Specifies the Reduction Date.';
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
                field("Size Code"; Rec."Size Code")
                {
                    ToolTip = 'Specifies the Size Code.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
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
                field("Reduction Method"; Rec."Reduction Method")
                {
                    ToolTip = 'Specifies the Reduction Method.';
                    Visible = false;
                }
                field(Value; Rec.Value)
                {
                    ToolTip = 'Specifies the Value.';
                    Visible = false;
                }
                field("Change Gross Sales Prices"; Rec."Change Gross Sales Prices")
                {
                    ToolTip = 'Specifies if the Gross Sales Prices will be changed.';
                    Visible = false;
                }
                field("Change Sales Price Table"; Rec."Change Sales Price Table")
                {
                    ToolTip = 'Specifies if the sales price in the sales price table will be changed.';
                    Visible = false;
                }
                field("Change Item Cards"; Rec."Change Item Cards")
                {
                    ToolTip = 'Specifies if the sales price on the item will be changed.';
                    Visible = false;
                }
                field("Change Label Prices"; Rec."Change Label Prices")
                {
                    ToolTip = 'Specifies if the label prices will be changed.';
                    Visible = false;
                }
                field("Inventory Sales Value Price"; Rec."Inventory Sales Value Price")
                {
                    ToolTip = 'Specifies the Inventory Sales Value Price.';
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    ToolTip = 'Specifies the Label Price (LCY).';
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the current Gross Sales Price (LCY).';
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field("New Label Price (LCY)"; Rec."New Label Price (LCY)")
                {
                    ToolTip = 'Specifies the New Label Price (LCY).';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    Visible = false;
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the inventory.';
                    Visible = false;
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the new inventory.';
                    Visible = false;
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ToolTip = 'Specifies the Reduction Amount.';
                    Visible = false;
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
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

