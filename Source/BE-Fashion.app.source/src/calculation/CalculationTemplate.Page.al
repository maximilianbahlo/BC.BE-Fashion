page 5138722 "Calculation Template"
{
    Caption = 'Calculation Template';
    PageType = ListPlus;
    SourceTable = "Calculation Template Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Compare Type"; "Compare Type")
                {
                }
                field("Compare Code 1"; "Compare Code 1")
                {

                    trigger OnValidate()
                    begin
                        CompareCode1OnAfterValidate();
                    end;
                }
                field("Description Calculation 1"; "Description Calculation 1")
                {
                }
                field("Compare Code 2"; "Compare Code 2")
                {

                    trigger OnValidate()
                    begin
                        CompareCode2OnAfterValidate();
                    end;
                }
                field("Description Calculation 2"; "Description Calculation 2")
                {
                }
                field("Compare Code 3"; "Compare Code 3")
                {

                    trigger OnValidate()
                    begin
                        CompareCode3OnAfterValidate();
                    end;
                }
                field("Description Calculation 3"; "Description Calculation 3")
                {
                }
                field("Compare Code 4"; "Compare Code 4")
                {

                    trigger OnValidate()
                    begin
                        CompareCode4OnAfterValidate();
                    end;
                }
                field("Description Calculation 4"; "Description Calculation 4")
                {
                }
                field("Compare Code 5"; "Compare Code 5")
                {

                    trigger OnValidate()
                    begin
                        CompareCode5OnAfterValidate();
                    end;
                }
                field("Description Calculation 5"; "Description Calculation 5")
                {
                }
            }
            part(Control1140016; "Calculation Template Line")
            {
                SubPageLink = Code = FIELD(Code);
                SubPageView = SORTING(Code, "Line No.");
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
                Visible = true;
            }
        }
    }

    actions
    {
    }

    local procedure CompareCode1OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode2OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode3OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode4OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode5OnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

