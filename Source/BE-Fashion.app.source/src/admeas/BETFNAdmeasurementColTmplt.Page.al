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
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("&Admeasurement Scale Column")
            {
                Caption = 'Columns';
                ToolTip = 'Columns';
                Image = Column;
                RunObject = page "BET FN Admeas Col Tmplt Ln";
                RunPageLink = "Admeas. Template Column Header" = field(Code);
                RunPageView = sorting("Admeas. Template Column Header", Caption);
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
