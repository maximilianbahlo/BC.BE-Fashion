page 5079348 "Sales Bonus Item"
{
    Caption = 'Sales Bonus Items';
    PageType = List;
    SourceTable = "Sales Bonus Item";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Type)
                {
                }
                field("Code"; Code)
                {
                }
                field("Item Variant"; "Item Variant")
                {
                    Editable = "Item VariantEditable";
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Editable = ColourEditable;
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = "Size RunEditable";
                    Visible = false;
                }
                field(Size; Size)
                {
                    Editable = SizeEditable;
                    Visible = false;
                }
                field(Subtype; Subtype)
                {
                    Editable = SubtypeEditable;
                }
                field("Sub Code"; "Sub Code")
                {
                    Editable = "Sub CodeEditable";
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Bonus Code"; "Bonus Code")
                {
                }
                field("Bonus Type"; "Bonus Type")
                {
                    DrillDown = false;
                    Lookup = false;
                }
                field("Bonus Amount"; "Bonus Amount")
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
        if Type = Type::Item then
            "Item VariantEditable" := true
        else
            "Item VariantEditable" := false;
    end;

    local procedure ColourOnBeforeInput()
    begin
        if Type = Type::Item then
            ColourEditable := true
        else
            ColourEditable := false;
    end;

    local procedure SizeRunOnBeforeInput()
    begin
        if Type = Type::Item then
            "Size RunEditable" := true
        else
            "Size RunEditable" := false;
    end;

    local procedure SizeOnBeforeInput()
    begin
        if Type = Type::Item then
            SizeEditable := true
        else
            SizeEditable := false;
    end;

    local procedure SubtypeOnBeforeInput()
    begin
        if Type = Type::Item then
            SubtypeEditable := false
        else
            SubtypeEditable := true;
    end;

    local procedure SubCodeOnBeforeInput()
    begin
        if Type = Type::Item then
            "Sub CodeEditable" := false
        else
            "Sub CodeEditable" := true;
    end;
}

