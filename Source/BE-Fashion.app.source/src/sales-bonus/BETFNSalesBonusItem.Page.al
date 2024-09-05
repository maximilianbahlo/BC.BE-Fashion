/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079348 "BET FN Sales Bonus Item"
{
    ApplicationArea = All;
    Caption = 'Sales Bonus Items';
    PageType = List;
    SourceTable = "BET FN Sales Bonus Item";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                    trigger OnValidate()
                    begin
                        UpdateEditable();
                    end;
                }
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Item Variant"; Rec."Item Variant")
                {
                    ToolTip = 'Specifies the Item Variant.';
                    Editable = ItemVariantEditable;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = ColourEditable;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = SizeRunEditable;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = SizeEditable;
                    Visible = false;
                }
                field(Subtype; Rec.Subtype)
                {
                    ToolTip = 'Specifies the Subtype.';
                    Editable = SubtypeEditable;
                }
                field("Sub Code"; Rec."Sub Code")
                {
                    ToolTip = 'Specifies the Sub Code.';
                    Editable = SubCodeEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                }
                field("Bonus Code"; Rec."Bonus Code")
                {
                    ToolTip = 'Specifies the Bonus Code.';
                }
                field("Sales Bonus Type"; Rec."Sales Bonus Type")
                {
                    ToolTip = 'Specifies the Bonus Type.';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Bonus Amount"; Rec."Bonus Amount")
                {
                    ToolTip = 'Specifies the Bonus Amount.';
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

