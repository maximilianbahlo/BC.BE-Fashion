/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
page 5138719 "BET FN Accessory"
{
    ApplicationArea = All;
    Caption = 'Accessories';
    CardPageId = "BET FN Accessory Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Accessory";
    UsageCategory = Lists;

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
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
                field("Nos. Description Lines"; Rec."Nos. Description Lines")
                {
                    ToolTip = 'Specifies the Nos. Description Lines.';
                }
                field(Class; Rec.Class)
                {
                    ToolTip = 'Specifies the Class.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field(Producer; Rec.Producer)
                {
                    ToolTip = 'Specifies the Producer.';
                }
                field("Producer Name"; Rec."Producer Name")
                {
                    ToolTip = 'Specifies the Producer Name.';
                }
                field("Producer Comment"; Rec."Producer Comment")
                {
                    ToolTip = 'Specifies the Producer Comment.';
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
                Visible = true;
            }
        }
    }

    actions
    {
    }

    procedure PushFilter(var BETFNAccessory: Record "BET FN Accessory")
    begin
        BETFNAccessory.CopyFilters(Rec);
    end;
}