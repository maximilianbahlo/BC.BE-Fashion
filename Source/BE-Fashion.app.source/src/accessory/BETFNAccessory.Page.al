/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138719 "BET FN Accessory"
{
    ApplicationArea = All;
    Caption = 'Accessories';
    CardPageID = "BET FN Accessory Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Accessory";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Nos. Description Lines"; Rec."Nos. Description Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Nos. Description Lines.';
                }
                field(Class; Rec.Class)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field(Producer; Rec.Producer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer.';
                }
                field("Producer Name"; Rec."Producer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Name.';
                }
                field("Producer Comment"; Rec."Producer Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Comment.';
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

    [Scope('OnPrem')]
    procedure PushFilter(var Accessoir_LT: Record "BET FN Accessory")
    begin
        Accessoir_LT.CopyFilters(Rec);
    end;
}

//#pragma implicitwith restore

