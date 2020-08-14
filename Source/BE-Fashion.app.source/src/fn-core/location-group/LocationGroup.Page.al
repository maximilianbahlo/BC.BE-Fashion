page 5232546 "Location Group"
{
    ApplicationArea = All;
    Caption = 'Location Group';
    PageType = List;
    SourceTable = "Location Group";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("No. of Locations assigned"; "No. of Locations assigned")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Locationgroup")
            {
                Caption = '&Locationgroup';
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Location Assigned";
                    RunPageLink = "Location Group Code" = FIELD(Code);
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

