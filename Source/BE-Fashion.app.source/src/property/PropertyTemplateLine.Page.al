page 5138715 "Property Template Line"
{
    AutoSplitKey = true;
    Caption = 'Property Template Line';
    PageType = List;
    SourceTable = "Property Template Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Property Group"; "Property Group")
                {
                    Style = Strong;
                    StyleExpr = "Property GroupEmphasize";

                    trigger OnValidate()
                    begin
                        PropertyGroupOnAfterValidate();
                    end;
                }
                field("Property Group Description"; "Property Group Description")
                {
                    Style = Strong;
                    StyleExpr = PropertyGroupDescriptionEmphas;
                }
                field("Property Group Description 2"; "Property Group Description 2")
                {
                    Style = Strong;
                    StyleExpr = PropertyGroupDescription2Empha;
                }
                field(Property; Property)
                {
                }
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field("Property Class"; "Property Class")
                {
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("&Property")
            {
                Caption = '&Property';
                action("&Descriptions")
                {
                    Caption = '&Descriptions';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Property Text Header";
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

