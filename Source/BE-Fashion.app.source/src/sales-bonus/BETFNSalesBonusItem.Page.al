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
                }
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Item Variant"; Rec."Item Variant")
                {
                    ToolTip = 'Specifies the Item Variant.';
                    Editable = "Item VariantEditable";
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
                    Editable = "Size RunEditable";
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
                    Editable = "Sub CodeEditable";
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
        "Sub CodeEditable" := true;
        SubtypeEditable := true;
        SizeEditable := true;
        "Size RunEditable" := true;
        ColourEditable := true;
        "Item VariantEditable" := true;
    end;

    var
        ColourEditable: Boolean;
        "Item VariantEditable": Boolean;
        SizeEditable: Boolean;
        "Size RunEditable": Boolean;
        "Sub CodeEditable": Boolean;
        SubtypeEditable: Boolean;

    local procedure ItemVariantOnBeforeInput()
    begin
        if Rec.Type = Rec.Type::Item then
            "Item VariantEditable" := true
        else
            "Item VariantEditable" := false;
    end;

    local procedure ColourOnBeforeInput()
    begin
        if Rec.Type = Rec.Type::Item then
            ColourEditable := true
        else
            ColourEditable := false;
    end;

    local procedure SizeRunOnBeforeInput()
    begin
        if Rec.Type = Rec.Type::Item then
            "Size RunEditable" := true
        else
            "Size RunEditable" := false;
    end;

    local procedure SizeOnBeforeInput()
    begin
        if Rec.Type = Rec.Type::Item then
            SizeEditable := true
        else
            SizeEditable := false;
    end;

    local procedure SubtypeOnBeforeInput()
    begin
        if Rec.Type = Rec.Type::Item then
            SubtypeEditable := false
        else
            SubtypeEditable := true;
    end;

    local procedure SubCodeOnBeforeInput()
    begin
        if Rec.Type = Rec.Type::Item then
            "Sub CodeEditable" := false
        else
            "Sub CodeEditable" := true;
    end;
}

