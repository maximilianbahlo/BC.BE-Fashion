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
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Nos. Description Lines"; "Nos. Description Lines")
                {
                }
                field(Class; Class)
                {
                }
                field(Season; Season)
                {
                }
                field(Producer; Producer)
                {
                }
                field("Producer Name"; "Producer Name")
                {
                }
                field("Producer Comment"; "Producer Comment")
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

