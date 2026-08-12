/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
page 5138719 "BET FN Accessory"
{
    AccessByPermission = tabledata "BET FN PDM Setup" = R;
    ApplicationArea = All;
    Caption = 'Accessories';
    CardPageId = "BET FN Accessory Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Accessory";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field("Nos. Description Lines"; Rec."Nos. Description Lines")
                {
                }
                field(Class; Rec.Class)
                {
                }
                field(Season; Rec.Season)
                {
                }
                field(Producer; Rec.Producer)
                {
                }
                field("Producer Name"; Rec."Producer Name")
                {
                }
                field("Producer Comment"; Rec."Producer Comment")
                {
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