page 5138719 Accessories
{
    Caption = 'Accessories';
    CardPageID = "Accessory Card";
    Editable = false;
    PageType = List;
    SourceTable = Accessories;
    UsageCategory = Administration;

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
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Nos. Description Lines"; "Nos. Description Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Nos. Description Lines.';
                }
                field(Class; Class)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field(Producer; Producer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer.';
                }
                field("Producer Name"; "Producer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Name.';
                }
                field("Producer Comment"; "Producer Comment")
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
    procedure PushFilter(var Accessoir_LT: Record Accessories)
    begin
        Accessoir_LT.CopyFilters(Rec);
    end;
}

