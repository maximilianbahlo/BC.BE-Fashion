page 5079304 "Sales Price List Export"
{
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part

    Caption = 'Sales Price List';
    Editable = false;
    PageType = List;
    SourceTable = "Sales Price Liste Export";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = VariantIsVisible_G;
                }
                field("Size Run"; "Size Run")
                {
                    Visible = SizeRunIsVisible_G;
                }
                field(Size; Size)
                {
                    Visible = SizeIsVisible_G;
                }
                field(Colour; Colour)
                {
                    Visible = ColourIsVisible_G;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Visible = EANIsVisible_G;
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = ColourTextIsVisible_G;
                }
                field("Sequence Size"; "Sequence Size")
                {
                    Visible = false;
                }
                field("Cust. Price Group 1"; "Cust. Price Group 1")
                {
                }
                field("Cust. Price Group 1 Currency"; "Cust. Price Group 1 Currency")
                {
                }
                field("Cust. Price Group 1 Price"; "Cust. Price Group 1 Price")
                {
                }
                field("Cust. Price Group 2"; "Cust. Price Group 2")
                {
                }
                field("Cust. Price Group 2 Currency"; "Cust. Price Group 2 Currency")
                {
                }
                field("Cust. Price Group 2 Price"; "Cust. Price Group 2 Price")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079203; "Model Assigned Colours FactBox")
            {
                SubPageLink = "Item No." = FIELD("Item No.");
            }
            part(Control5079202; "Model Variants FactBox")
            {
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Model Card")
            {
                Caption = 'Model Card';
                Image = Item;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Model Card";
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
    procedure SetTmpRec(var SalesPriceListeTMP_PT: Record "Sales Price Liste Export")
    begin
        SalesPriceListeTMP_PT.Reset();
        Copy(SalesPriceListeTMP_PT, true);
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

