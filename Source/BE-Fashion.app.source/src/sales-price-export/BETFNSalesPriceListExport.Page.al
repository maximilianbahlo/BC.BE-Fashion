/// <summary>
/// [sales-price-export]
/// Modules: 
/// </summary>
page 5079304 "BET FN Sales Price List Export"
{
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part

    ApplicationArea = All;
    Caption = 'Sales Price List';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Sales Price List Export";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = VariantIsVisible_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = SizeRunIsVisible_G;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = SizeIsVisible_G;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = ColourIsVisible_G;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Visible = EANIsVisible_G;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = ColourTextIsVisible_G;
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence Size.';
                    Visible = false;
                }
                field("Cust. Price Group 1"; Rec."Cust. Price Group 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group 1.';
                }
                field("Cust. Price Group 1 Currency"; Rec."Cust. Price Group 1 Currency")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency of Customer Price Group 1.';
                }
                field("Cust. Price Group 1 Price"; Rec."Cust. Price Group 1 Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price of Customer Price Group 1.';
                }
                field("Cust. Price Group 2"; Rec."Cust. Price Group 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group 2.';
                }
                field("Cust. Price Group 2 Currency"; Rec."Cust. Price Group 2 Currency")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency of Customer Price Group 2.';
                }
                field("Cust. Price Group 2 Price"; Rec."Cust. Price Group 2 Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price of Customer Price Group 2.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079203; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Item No.");
            }
            part(Control5079202; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Model Card")
            {
                ApplicationArea = All;
                Caption = 'Model Card';
                Tooltip = 'Model Card';
                Image = Item;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Model Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
        }
    }

    var
        VariantIsVisible_G: Boolean;
        SizeRunIsVisible_G: Boolean;
        SizeIsVisible_G: Boolean;
        ColourIsVisible_G: Boolean;
        ColourTextIsVisible_G: Boolean;
        EANIsVisible_G: Boolean;

    [Scope('OnPrem')]
    procedure SetTmpRec(var SalesPriceListeTMP_PT: Record "BET FN Sales Price List Export")
    begin
        SalesPriceListeTMP_PT.Reset();
        Rec.Copy(SalesPriceListeTMP_PT, true);
    end;

    [Scope('OnPrem')]
    procedure SetColumns(Level_P: Option Artikel,Artikelfarbe,Artikelvariante)
    begin
        VariantIsVisible_G := true;
        SizeRunIsVisible_G := true;
        SizeIsVisible_G := true;
        ColourIsVisible_G := true;
        ColourTextIsVisible_G := true;
        EANIsVisible_G := true;

        case Level_P of
            Level_P::Artikel:
                begin
                    VariantIsVisible_G := false;
                    SizeRunIsVisible_G := false;
                    SizeIsVisible_G := false;
                    ColourIsVisible_G := false;
                    ColourTextIsVisible_G := false;
                    EANIsVisible_G := false;
                end;

            Level_P::Artikelfarbe:
                begin
                    VariantIsVisible_G := false;
                    SizeRunIsVisible_G := false;
                    SizeIsVisible_G := false;
                    EANIsVisible_G := false;
                end;
        end;
    end;
}

