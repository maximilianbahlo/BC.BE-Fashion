/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232718 "BET FN Pickg Prpsl Presel Dtl"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Picking Proposal Presel. Det.';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Pickg Prpsl Presel Dtl";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                }
                field("Outstanding Amount (LCY)"; Rec."Outstanding Amount (LCY)")
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    DecimalPlaces = 0 : 2;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Shipment Amount (LCY)"; Rec."Shipment Amount (LCY)")
                {
                }
                field("Shipment Quantity"; Rec."Shipment Quantity")
                {
                    DecimalPlaces = 0 : 2;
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
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("Source Document"; Rec."Source Document")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

