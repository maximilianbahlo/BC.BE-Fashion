/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079223 "BET FN Item Oversizes"
{
    AccessByPermission = tabledata "BET FN Item Oversizes" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Oversizes';
    DataCaptionFields = "Item No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Item Oversizes";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Oversize Charge %"; Rec."Oversize Charge %")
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
}

