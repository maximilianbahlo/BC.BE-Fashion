/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138697 "BET FN Admeasurement Col Tmplt"
{
    ApplicationArea = All;
    Caption = 'Admeas. Column Template';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Admeasurement Col Tmplt";
    UsageCategory = Lists;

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
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("&Admeasurement Scale Column")
            {
                ApplicationArea = All;
                Caption = 'Columns';
                Tooltip = 'Columns';
                Image = Column;
                RunObject = Page "BET FN Admeas Col Tmplt Ln";
                RunPageLink = "Admeas. Template Column Header" = FIELD(Code);
                RunPageView = SORTING("Admeas. Template Column Header", Caption);
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Admeasurement Scale Column_Promoted"; "&Admeasurement Scale Column")
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        CurrPage.LookupMode(true);
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}
