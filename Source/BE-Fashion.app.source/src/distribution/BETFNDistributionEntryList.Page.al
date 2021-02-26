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
        area(content)
        {
            repeater(Control5079234)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution No.';
                }
                field("Distribution Line Type"; Rec."Distribution Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Line Type.';
                }
                field("Distribution Line No."; Rec."Distribution Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Line No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the location code from which will be distributed.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field(Ranking; Rec.Ranking)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';
                    Visible = false;
                }
                field("Ranking %"; Rec."Ranking %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking %.';
                    Visible = false;
                }
                field("Packing Units"; Rec."Packing Units")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Units.';
                    Visible = false;
                }
                field("Qty. (Distributed)"; Rec."Qty. (Distributed)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Distributed).';
                    Visible = false;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Direct Shipment is used.';
                }
                field("Purchase Order Created"; Rec."Purchase Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order was created.';
                }
                field("Transfer Order Created"; Rec."Transfer Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the a transfer order was created.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field(Stored; Rec.Stored)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Stored".';
                    Visible = false;
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                    Visible = false;
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Category.';
                    Visible = false;
                }
                field("Initial Distribution"; Rec."Initial Distribution")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the distribution was an initial distribution.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Origin Order No."; Rec."Origin Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Order No.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Visible = false;
                }
                field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price (LCY).';
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                    Visible = false;
                }
                field("Registering Date"; Rec."Registering Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Date.';
                }
                field("Registering Time"; Rec."Registering Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Time.';
                }
            }
        }
    }

    actions
    {
    }
}

