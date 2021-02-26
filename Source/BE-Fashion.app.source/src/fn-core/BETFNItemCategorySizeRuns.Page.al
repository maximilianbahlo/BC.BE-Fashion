/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079210 "BET FN Item Category Size Runs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Category Size Runs';
    DataCaptionFields = "Item Category Code", "Size Run";
    PageType = List;
    SourceTable = "BET FN Item Category Size Run";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Description Size Run"; Rec."Description Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Description.';
                    Caption = 'Description Size Run';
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
            systempart(Control1117300000; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        AllSizes_G := '';
        SizesAssigned_GT.Reset();
        SizesAssigned_GT.SetCurrentKey("Size Run", Sequence);
        SizesAssigned_GT.SetRange("Size Run", Rec."Size Run");
        if SizesAssigned_GT.Find('-') then
            repeat
                AllSizes_G := AllSizes_G + SizesAssigned_GT.Size + '  ';
            until SizesAssigned_GT.Next() = 0;
        AllSizes_G := DelChr(AllSizes_G, '>', ' ');
    end;

    var
        SizesAssigned_GT: Record "BET FN Sizes Assigned";
        AllSizes_G: Text[250];
}

