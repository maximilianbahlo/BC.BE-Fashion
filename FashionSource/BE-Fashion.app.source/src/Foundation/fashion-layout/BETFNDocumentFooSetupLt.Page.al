/// <summary>
/// [fashion-layout]
/// Modules: 
/// </summary>
page 5407828 "BET FN Document Foo Setup Lt"
{
    AccessByPermission = tabledata "BET FN Document Footer Setup" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Document Footer Setup List';
    CardPageId = "BET FN Document Foo Setup Crd";
    PageType = List;
    SourceTable = "BET FN Document Footer Setup";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Report ID"; Rec."Report ID")
                {
                }
                field("Language Code"; Rec."Language Code")
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Footer Column 1 Row 1"; Rec."Footer Column 1 Row 1")
                {
                    Visible = false;
                }
                field("Footer Column 1 Row 2"; Rec."Footer Column 1 Row 2")
                {
                    Visible = false;
                }
                field("Footer Column 1 Row 3"; Rec."Footer Column 1 Row 3")
                {
                    Visible = false;
                }
                field("Footer Column 1 Row 4"; Rec."Footer Column 1 Row 4")
                {
                    Visible = false;
                }
                field("Footer Column 2 Row 1"; Rec."Footer Column 2 Row 1")
                {
                    Visible = false;
                }
                field("Footer Column 2 Row 2"; Rec."Footer Column 2 Row 2")
                {
                    Visible = false;
                }
                field("Footer Column 2 Row 3"; Rec."Footer Column 2 Row 3")
                {
                    Visible = false;
                }
                field("Footer Column 2 Row 4"; Rec."Footer Column 2 Row 4")
                {
                    Visible = false;
                }
                field("Footer Column 3 Row 1"; Rec."Footer Column 3 Row 1")
                {
                    Visible = false;
                }
                field("Footer Column 3 Row 2"; Rec."Footer Column 3 Row 2")
                {
                    Visible = false;
                }
                field("Footer Column 3 Row 3"; Rec."Footer Column 3 Row 3")
                {
                    Visible = false;
                }
                field("Footer Column 3 Row 4"; Rec."Footer Column 3 Row 4")
                {
                    Visible = false;
                }
                field("Footer Column 4 Row 1"; Rec."Footer Column 4 Row 1")
                {
                    Visible = false;
                }
                field("Footer Column 4 Row 2"; Rec."Footer Column 4 Row 2")
                {
                    Visible = false;
                }
                field("Footer Column 4 Row 3"; Rec."Footer Column 4 Row 3")
                {
                    Visible = false;
                }
                field("Footer Column 4 Row 4"; Rec."Footer Column 4 Row 4")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079206; Links)
            {
            }
            systempart(Control5079207; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

