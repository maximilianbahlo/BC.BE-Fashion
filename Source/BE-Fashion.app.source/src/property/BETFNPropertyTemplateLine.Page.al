/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138715 "BET FN Property Template Line"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Property Template Line';
    PageType = List;
    SourceTable = "BET FN Property Template Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Property Group"; "Property Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property Group.';
                    Style = Strong;
                    StyleExpr = "Property GroupEmphasize";

                    trigger OnValidate()
                    begin
                        PropertyGroupOnAfterValidate();
                    end;
                }
                field("Property Group Description"; "Property Group Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property Group Description.';
                    Style = Strong;
                    StyleExpr = PropertyGroupDescriptionEmphas;
                }
                field("Property Group Description 2"; "Property Group Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property Group Description 2.';
                    Style = Strong;
                    StyleExpr = PropertyGroupDescription2Empha;
                }
                field(Property; Property)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Property Class"; "Property Class")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property Class.';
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
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Property")
            {
                Caption = '&Property';
                action("&Descriptions")
                {
                    ApplicationArea = All;
                    Caption = '&Descriptions';
                    Tooltip = '&Descriptions';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN Property Text Header";
                    RunPageLink = Code = FIELD(Code);
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PropertyGroupOnFormat();
        PropertyGroupDescriptionOnForm();
        PropertyGroupDescription2OnFor();
    end;

    var
        [InDataSet]
        "Property GroupEmphasize": Boolean;
        [InDataSet]
        PropertyGroupDescriptionEmphas: Boolean;
        [InDataSet]
        PropertyGroupDescription2Empha: Boolean;

    local procedure PropertyGroupOnAfterValidate()
    begin
        CalcFields("Property Group Description", "Property Group Description 2");
    end;

    local procedure PropertyGroupOnFormat()
    begin
        "Property GroupEmphasize" := "Property Group" <> '';
    end;

    local procedure PropertyGroupDescriptionOnForm()
    begin
        PropertyGroupDescriptionEmphas := "Property Group" <> '';
    end;

    local procedure PropertyGroupDescription2OnFor()
    begin
        PropertyGroupDescription2Empha := "Property Group" <> '';
    end;
}

