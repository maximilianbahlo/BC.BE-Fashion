/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138715 "BET FN Property Template Line"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Property Template Line';
    PageType = List;
    SourceTable = "BET FN Property Template Line";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Property Group"; Rec."Property Group")
                {
                    ToolTip = 'Specifies the Property Group.';
                    Style = Strong;
                    StyleExpr = "Property GroupEmphasize";

                    trigger OnValidate()
                    begin
                        PropertyGroupOnAfterValidate();
                    end;
                }
                field("Property Group Description"; Rec."Property Group Description")
                {
                    ToolTip = 'Specifies the Property Group Description.';
                    Style = Strong;
                    StyleExpr = PropertyGroupDescriptionEmphas;
                }
                field("Property Group Description 2"; Rec."Property Group Description 2")
                {
                    ToolTip = 'Specifies the Property Group Description 2.';
                    Style = Strong;
                    StyleExpr = PropertyGroupDescription2Empha;
                }
                field(Property; Rec.Property)
                {
                    ToolTip = 'Specifies the Property.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Property Class"; Rec."Property Class")
                {
                    ToolTip = 'Specifies the Property Class.';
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
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Property")
            {
                Caption = 'Property';
                action("&Descriptions")
                {
                    Caption = 'Descriptions';
                    ToolTip = 'Descriptions';
                    Image = View;
                    RunObject = page "BET FN Property Text Header";
                    RunPageLink = Code = field(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Descriptions_Promoted"; "&Descriptions")
                {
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
        PropertyGroupDescription2Empha: Boolean;
        PropertyGroupDescriptionEmphas: Boolean;
        "Property GroupEmphasize": Boolean;

    local procedure PropertyGroupOnAfterValidate()
    begin
        Rec.CalcFields("Property Group Description", "Property Group Description 2");
    end;

    local procedure PropertyGroupOnFormat()
    begin
        "Property GroupEmphasize" := Rec."Property Group" <> '';
    end;

    local procedure PropertyGroupDescriptionOnForm()
    begin
        PropertyGroupDescriptionEmphas := Rec."Property Group" <> '';
    end;

    local procedure PropertyGroupDescription2OnFor()
    begin
        PropertyGroupDescription2Empha := Rec."Property Group" <> '';
    end;
}

