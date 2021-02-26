/// <summary>
/// [product-planning]
/// Modules: 
/// </summary>
page 5079305 "BET FN Product Planning"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 auskommentiert

    Caption = 'Product Planning';
    PageType = Card;
    SourceTable = "BET FN Product Planning";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300035)
                {
                    ShowCaption = false;
                    field("Code"; Rec.Code)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Code.';

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Plan Type"; Rec."Plan Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Type.';

                        trigger OnValidate()
                        begin
                            PlanTypeOnAfterValidate();
                        end;
                    }
                    field(Season; Rec.Season)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Season.';

                        trigger OnValidate()
                        begin
                            SeasonOnAfterValidate();
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = "Item No.Editable";
                    }
                    field(Colour; Rec.Colour)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Editable = ColourEditable;
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No.';
                        Editable = "Vendor No.Editable";
                    }
                    field(Division; Rec.Division)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Division.';
                        Editable = DivisionEditable;
                    }
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Code.';
                        Editable = "Item Category CodeEditable";
                    }
                    field("Delivery Type"; Rec."Delivery Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Delivery Type.';

                        trigger OnValidate()
                        begin
                            DeliveryTypeOnAfterValidate();
                        end;
                    }
                    field("1. Delivery Date"; Rec."1. Delivery Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the first Delivery Date.';
                        Editable = "1. Delivery DateEditable";
                    }
                    field("Delivery Rhythm"; Rec."Delivery Rhythm")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Delivery Rhythm.';
                        Editable = "Delivery RhythmEditable";
                    }
                }
                group(Control1117300034)
                {
                    ShowCaption = false;
                    field("Creating Date"; Rec."Creating Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creating Date.';
                    }
                    field("End Date"; Rec."End Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the End Date.';
                    }
                    field("Not activ"; Rec."Not activ")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if product planning is inactive.';
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
        [InDataSet]
        "Item No.Editable": Boolean;
        [InDataSet]
        ColourEditable: Boolean;
        [InDataSet]
        "Vendor No.Editable": Boolean;
        [InDataSet]
        DivisionEditable: Boolean;
        [InDataSet]
        "Item Category CodeEditable": Boolean;
        [InDataSet]
        "Product Group CodeEditable": Boolean;
        [InDataSet]
        "Delivery RhythmEditable": Boolean;
        [InDataSet]
        "1. Delivery DateEditable": Boolean;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

