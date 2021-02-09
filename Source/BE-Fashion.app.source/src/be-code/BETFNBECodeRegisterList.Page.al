#pragma implicitwith disable
page 5079408 "BET FN BE-Code Register List"
{
    ApplicationArea = All;
    Caption = 'BET FN BE-Code Register List';
    CardPageID = "BET FN BE-Code Register Card";
    PageType = List;
    SourceTable = "BET FN BE-Code Register";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Filecontent; Rec.Content)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Content.';
                }
                field(Baseurl; Rec.Baseurl)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Baseurl.';
                }
                field(Path; Rec.Path)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Path.';
                }
                field(Parameters; Rec.Parameters)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Parameters.';
                }
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

