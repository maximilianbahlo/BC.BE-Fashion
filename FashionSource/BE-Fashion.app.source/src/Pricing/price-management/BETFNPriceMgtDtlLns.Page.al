/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079254 "BET FN Price Mgt Dtl Lns"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Price Management Detail Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Detail Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
#pragma warning disable AL0432
            repeater(Control5079240)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Size Code"; Rec."Size Code")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Visible = false;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                }
                field("Exp. Inventory Sales Value"; Rec."Exp. Inventory Sales Value")
                {
                }
                field("Exp. New Inventory Sales Value"; Rec."Exp. New Inventory Sales Value")
                {
                }
                field("Exp. Reduction Amount"; Rec."Exp. Reduction Amount")
                {
                }
                field("Reduction Method"; Rec."Reduction Method")
                {
                    Visible = false;
                }
                field(Value; Rec.Value)
                {
                    Visible = false;
                }
                field("Change Gross Sales Prices"; Rec."Change Gross Sales Prices")
                {
                    Visible = false;
                }
                field("Change Sales Price Table"; Rec."Change Sales Price Table")
                {
                    Visible = false;
                }
                field("Change Item Cards"; Rec."Change Item Cards")
                {
                    Visible = false;
                }
                field("Change Label Prices"; Rec."Change Label Prices")
                {
                    Visible = false;
                }
                field("Inventory Sales Value Price"; Rec."Inventory Sales Value Price")
                {
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                }
                field("New Label Price (LCY)"; Rec."New Label Price (LCY)")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    Visible = false;
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    Visible = false;
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    Visible = false;
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    Visible = false;
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Caption = 'Ident Numbers Type';
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                    Visible = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    Enabled = false;
                    Visible = false;
                }
            }
#pragma warning restore AL0432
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

