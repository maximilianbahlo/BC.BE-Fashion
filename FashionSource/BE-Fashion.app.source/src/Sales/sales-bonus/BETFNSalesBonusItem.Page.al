/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079348 "BET FN Sales Bonus Item"
{
    AccessByPermission = tabledata "BET FN Sales Bonus" = r;
    ApplicationArea = All;
    Caption = 'Sales Bonus Items';
    PageType = List;
    SourceTable = "BET FN Sales Bonus Item";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    trigger OnValidate()
                    begin
                        UpdateEditable();
                    end;
                }
                field("Code"; Rec.Code)
                {
                }
                field("Item Variant"; Rec."Item Variant")
                {
                    Editable = ItemVariantEditable;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = ColourEditable;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = SizeRunEditable;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = SizeEditable;
                    Visible = false;
                }
                field(Subtype; Rec.Subtype)
                {
                    Editable = SubtypeEditable;
                }
                field("Sub Code"; Rec."Sub Code")
                {
                    Editable = SubCodeEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Bonus Code"; Rec."Bonus Code")
                {
                    Visible = false;
                }
                field("Sales Bonus Type"; Rec."Sales Bonus Type")
                {
                    DrillDown = false;
                    Lookup = false;
                }
                field("Bonus Amount"; Rec."Bonus Amount")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        SubCodeEditable := true;
        SubtypeEditable := true;
        SizeEditable := true;
        SizeRunEditable := true;
        ColourEditable := true;
        ItemVariantEditable := true;
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateEditable();
    end;

    trigger OnNewRecord(belowxrec: Boolean)
    begin
        UpdateEditable();
        if Rec.GetFilter("Bonus Code") <> '' then
            Rec.Validate("Bonus Code", CopyStr(Rec.GetFilter("Bonus Code"), 1, MaxStrLen(Rec."Bonus Code")));
    end;

    var
        ColourEditable: Boolean;
        ItemVariantEditable: Boolean;
        SizeEditable: Boolean;
        SizeRunEditable: Boolean;
        SubCodeEditable: Boolean;
        SubtypeEditable: Boolean;

    local procedure UpdateEditable()
    begin
        if Rec.Type = Rec.Type::Item then begin
            SubtypeEditable := false;
            SubCodeEditable := false;
            SizeEditable := true;
            SizeRunEditable := true;
            ColourEditable := true;
            ItemVariantEditable := true;
        end else begin
            SubCodeEditable := true;
            SubtypeEditable := true;
            SizeEditable := false;
            SizeRunEditable := false;
            ColourEditable := false;
            ItemVariantEditable := false;
        end;
    end;
}

