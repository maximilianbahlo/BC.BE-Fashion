/// <summary>
/// [fashion-layout]
/// Modules: 
/// </summary>
page 5407828 "BET FN Document Foo Setup Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Document Footer Setup List';
    CardPageID = "BET FN Document Foo Setup Crd";
    PageType = List;
    SourceTable = "BET FN Document Footer Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Report ID"; Rec."Report ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report ID.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Footer Column 1 Row 1"; Rec."Footer Column 1 Row 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 1 Row 1.';
                    Visible = false;
                }
                field("Footer Column 1 Row 2"; Rec."Footer Column 1 Row 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 1 Row 2.';
                    Visible = false;
                }
                field("Footer Column 1 Row 3"; Rec."Footer Column 1 Row 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 1 Row 3.';
                    Visible = false;
                }
                field("Footer Column 1 Row 4"; Rec."Footer Column 1 Row 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 1 Row 4.';
                    Visible = false;
                }
                field("Footer Column 2 Row 1"; Rec."Footer Column 2 Row 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 2 Row 1.';
                    Visible = false;
                }
                field("Footer Column 2 Row 2"; Rec."Footer Column 2 Row 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 2 Row 2.';
                    Visible = false;
                }
                field("Footer Column 2 Row 3"; Rec."Footer Column 2 Row 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 2 Row 3.';
                    Visible = false;
                }
                field("Footer Column 2 Row 4"; Rec."Footer Column 2 Row 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 2 Row 4.';
                    Visible = false;
                }
                field("Footer Column 3 Row 1"; Rec."Footer Column 3 Row 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 3 Row 1.';
                    Visible = false;
                }
                field("Footer Column 3 Row 2"; Rec."Footer Column 3 Row 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 3 Row 2.';
                    Visible = false;
                }
                field("Footer Column 3 Row 3"; Rec."Footer Column 3 Row 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 3 Row 3.';
                    Visible = false;
                }
                field("Footer Column 3 Row 4"; Rec."Footer Column 3 Row 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 3 Row 4.';
                    Visible = false;
                }
                field("Footer Column 4 Row 1"; Rec."Footer Column 4 Row 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 4 Row 1.';
                    Visible = false;
                }
                field("Footer Column 4 Row 2"; Rec."Footer Column 4 Row 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 4 Row 2.';
                    Visible = false;
                }
                field("Footer Column 4 Row 3"; Rec."Footer Column 4 Row 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 4 Row 3.';
                    Visible = false;
                }
                field("Footer Column 4 Row 4"; Rec."Footer Column 4 Row 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Footer Column 4 Row 4.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079206; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

