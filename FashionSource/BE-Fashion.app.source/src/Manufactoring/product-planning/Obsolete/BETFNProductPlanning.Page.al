/// <summary>
/// [product-planning]
/// OBSOLETE: Replaced by "Product Delivery Planning"
/// Modules: 
/// </summary>
page 5079305 "BET FN Product Planning"
{

    Caption = 'Product Planning (Obsolete)';
    PageType = Card;
    SourceTable = "BET FN Product Planning";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by "Product Delivery Planning Card" (Page 5594149).';
    ObsoleteTag = '27.6';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300035)
                {
                    ShowCaption = false;
                    field("Code"; Rec.Code)
                    {
                        trigger OnAssistEdit()
                        begin
#pragma warning disable AL0432
                            if Rec.AssistEdit(xRec) then
#pragma warning restore AL0432
                                CurrPage.Update();
                        end;
                    }
                    field("Plan Type"; Rec."Plan Type")
                    {
                        trigger OnValidate()
                        begin
                            PlanTypeOnAfterValidate();
                        end;
                    }
                    field(Season; Rec.Season)
                    {
                        trigger OnValidate()
                        begin
                            SeasonOnAfterValidate();
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        Editable = "Item No.Editable";
                    }
                    field(Colour; Rec.Colour)
                    {
                        Editable = ColourEditable;
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        Editable = "Vendor No.Editable";
                    }
                    field(Division; Rec.Division)
                    {
                        Editable = DivisionEditable;
                    }
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        Editable = "Item Category CodeEditable";
                    }
                    field("Delivery Type"; Rec."Delivery Type")
                    {
                        trigger OnValidate()
                        begin
                            DeliveryTypeOnAfterValidate();
                        end;
                    }
                    field("1. Delivery Date"; Rec."1. Delivery Date")
                    {
                        Editable = "1. Delivery DateEditable";
                    }
                    field("Delivery Rhythm"; Rec."Delivery Rhythm")
                    {
                        Editable = "Delivery RhythmEditable";
                    }
                }
                group(Control1117300034)
                {
                    ShowCaption = false;
                    field("Creating Date"; Rec."Creating Date")
                    {
                    }
                    field("End Date"; Rec."End Date")
                    {
                    }
                    field("Not activ"; Rec."Not activ")
                    {
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetPlanTypeEditable();
        SetDeliverytypeEditable();
    end;

    trigger OnInit()
    begin
        "1. Delivery DateEditable" := true;
        "Delivery RhythmEditable" := true;
        "Product Group CodeEditable" := true;
        "Item Category CodeEditable" := true;
        DivisionEditable := true;
        "Vendor No.Editable" := true;
        ColourEditable := true;
        "Item No.Editable" := true;
    end;

    var
        "1. Delivery DateEditable": Boolean;
        ColourEditable: Boolean;
        "Delivery RhythmEditable": Boolean;
        DivisionEditable: Boolean;
        "Item Category CodeEditable": Boolean;
        "Item No.Editable": Boolean;
        "Product Group CodeEditable": Boolean;
        "Vendor No.Editable": Boolean;

    /// <summary>
    /// SetPlanTypeEditable.
    /// </summary>
    procedure SetPlanTypeEditable()
    begin
        case Rec."Plan Type" of
            Rec."Plan Type"::Colour:
                begin
                    "Item No.Editable" := true;
                    ColourEditable := true;
                    "Vendor No.Editable" := false;
                    DivisionEditable := false;
                    "Item Category CodeEditable" := false;
                    "Product Group CodeEditable" := false;
                end;
            Rec."Plan Type"::Item:
                begin
                    "Item No.Editable" := true;
                    ColourEditable := false;
                    "Vendor No.Editable" := false;
                    DivisionEditable := false;
                    "Item Category CodeEditable" := false;
                    "Product Group CodeEditable" := false;
                end;
            Rec."Plan Type"::Vendor:
                begin
                    "Item No.Editable" := false;
                    ColourEditable := false;
                    "Vendor No.Editable" := true;
                    DivisionEditable := false;
                    "Item Category CodeEditable" := true;
                    "Product Group CodeEditable" := false;
                end;
            Rec."Plan Type"::Division:
                begin
                    "Item No.Editable" := false;
                    ColourEditable := false;
                    "Vendor No.Editable" := false;
                    DivisionEditable := true;
                    "Item Category CodeEditable" := false;
                    "Product Group CodeEditable" := false;
                end;
            Rec."Plan Type"::"Product Group":
                begin
                    "Item No.Editable" := false;
                    ColourEditable := false;
                    "Vendor No.Editable" := false;
                    DivisionEditable := false;
                    "Item Category CodeEditable" := true;
                    "Product Group CodeEditable" := true;
                end;
            Rec."Plan Type"::"Item Category":
                begin
                    "Item No.Editable" := false;
                    ColourEditable := false;
                    "Vendor No.Editable" := false;
                    "Item Category CodeEditable" := true;
                    "Product Group CodeEditable" := false;
                    DivisionEditable := true;
                end;
        end;
    end;

    /// <summary>
    /// SetDeliverytypeEditable.
    /// </summary>
    procedure SetDeliverytypeEditable()
    begin
        if Rec."Delivery Type" = Rec."Delivery Type"::Date then begin
            "Delivery RhythmEditable" := false;
            "1. Delivery DateEditable" := true;
        end else begin
            "Delivery RhythmEditable" := true;
            "1. Delivery DateEditable" := false;
        end;
    end;

    local procedure SeasonOnAfterValidate()
    begin
        SetPlanTypeEditable();
    end;

    local procedure PlanTypeOnAfterValidate()
    begin
        SetPlanTypeEditable();
    end;

    local procedure DeliveryTypeOnAfterValidate()
    begin
        SetDeliverytypeEditable();
    end;
}

