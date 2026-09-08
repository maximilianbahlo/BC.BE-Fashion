/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079435 "BET FN Distribution Entry List"
{
    AccessByPermission = tabledata "BET FN Distribution Hdr Purch" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Distribution Entry";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079234)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    Visible = false;
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                }
                field("Distribution Line Type"; Rec."Distribution Line Type")
                {
                }
                field("Distribution Line No."; Rec."Distribution Line No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field(Ranking; Rec.Ranking)
                {
                    Visible = false;
                }
                field("Ranking %"; Rec."Ranking %")
                {
                    Visible = false;
                }
                field("Packing Units"; Rec."Packing Units")
                {
                    Visible = false;
                }
                field("Qty. (Distributed)"; Rec."Qty. (Distributed)")
                {
                    Visible = false;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                }
                field("Purchase Order Created"; Rec."Purchase Order Created")
                {
                }
                field("Transfer Order Created"; Rec."Transfer Order Created")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field(Stored; Rec.Stored)
                {
                    Visible = false;
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    Visible = false;
                }
                field(Category; Rec.Category)
                {
                    Visible = false;
                }
                field("Initial Distribution"; Rec."Initial Distribution")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Origin Order No."; Rec."Origin Order No.")
                {
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    Visible = false;
                }
                field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                {
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("Registering Date"; Rec."Registering Date")
                {
                }
                field("Registering Time"; Rec."Registering Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

