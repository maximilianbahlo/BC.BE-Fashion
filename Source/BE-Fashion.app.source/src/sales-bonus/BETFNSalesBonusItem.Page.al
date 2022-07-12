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
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Item Variant"; Rec."Item Variant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant.';
                    Editable = "Item VariantEditable";
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = ColourEditable;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = "Size RunEditable";
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = SizeEditable;
                    Visible = false;
                }
                field(Subtype; Rec.Subtype)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Subtype.';
                    Editable = SubtypeEditable;
                }
                field("Sub Code"; Rec."Sub Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sub Code.';
                    Editable = "Sub CodeEditable";
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("Bonus Code"; Rec."Bonus Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bonus Code.';
                }
                field("Bonus Type"; Rec."Bonus Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bonus Type.';
                    DrillDown = false;
                    Lookup = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18473 field wil be replaced by new field Sales Bonus Type';
                    ObsoleteTag = '20.2';
                }
                field("Sales Bonus Type"; Rec."Sales Bonus Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bonus Type.';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Bonus Amount"; Rec."Bonus Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bonus Amount.';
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
        [InDataSet]
        "Item VariantEditable": Boolean;
        [InDataSet]
        ColourEditable: Boolean;
        [InDataSet]
        "Size RunEditable": Boolean;
        [InDataSet]
        SizeEditable: Boolean;
        [InDataSet]
        SubtypeEditable: Boolean;
        [InDataSet]
        "Sub CodeEditable": Boolean;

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

