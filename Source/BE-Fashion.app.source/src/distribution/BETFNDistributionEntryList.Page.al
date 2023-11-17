/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079435 "BET FN Distribution Entry List"
{
    // BEDAV DAN #786 23.12.16 erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Distribution Entry";

    layout
    {
        area(Content)
        {
            repeater(Control5079234)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ToolTip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                    ToolTip = 'Specifies the Distribution No.';
                }
                field("Distribution Line Type"; Rec."Distribution Line Type")
                {
                    ToolTip = 'Specifies the Distribution Line Type.';
                }
                field("Distribution Line No."; Rec."Distribution Line No.")
                {
                    ToolTip = 'Specifies the Distribution Line No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                    ToolTip = 'Specifies the location code from which will be distributed.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field(Ranking; Rec.Ranking)
                {
                    ToolTip = 'Specifies the Ranking.';
                    Visible = false;
                }
                field("Ranking %"; Rec."Ranking %")
                {
                    ToolTip = 'Specifies the Ranking %.';
                    Visible = false;
                }
                field("Packing Units"; Rec."Packing Units")
                {
                    ToolTip = 'Specifies the Packing Units.';
                    Visible = false;
                }
                field("Qty. (Distributed)"; Rec."Qty. (Distributed)")
                {
                    ToolTip = 'Specifies the Quantity (Distributed).';
                    Visible = false;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    ToolTip = 'Specifies if Direct Shipment is used.';
                }
                field("Purchase Order Created"; Rec."Purchase Order Created")
                {
                    ToolTip = 'Specifies if a purchase order was created.';
                }
                field("Transfer Order Created"; Rec."Transfer Order Created")
                {
                    ToolTip = 'Specifies the a transfer order was created.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field(Stored; Rec.Stored)
                {
                    ToolTip = 'Specifies "Stored".';
                    Visible = false;
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    ToolTip = 'Specifies the Shop Class Code.';
                    Visible = false;
                }
                field(Category; Rec.Category)
                {
                    ToolTip = 'Specifies the Category.';
                    Visible = false;
                }
                field("Initial Distribution"; Rec."Initial Distribution")
                {
                    ToolTip = 'Specifies if the distribution was an initial distribution.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Origin Order No."; Rec."Origin Order No.")
                {
                    ToolTip = 'Specifies the Origin Order No.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                    Visible = false;
                }
                field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the Gross Sales Price (LCY).';
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the Unit Cost (LCY).';
                    Visible = false;
                }
                field("Registering Date"; Rec."Registering Date")
                {
                    ToolTip = 'Specifies the Registering Date.';
                }
                field("Registering Time"; Rec."Registering Time")
                {
                    ToolTip = 'Specifies the Registering Time.';
                }
            }
        }
    }

    actions
    {
    }
}

