page 5407641 "BET FN Value Add Serv Ass FB"
{
    Caption = 'Assigned Value Added Services';
    ApplicationArea = All;
    PageType = ListPart;
    SourceTable = "BET FN Value Added Serv. Ass.";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("VAS Description"; Rec."VAS Description")
                {
                    ToolTip = 'Specifies the Description of the VAS', Comment = '%';
                }
                field("Value Added Service Code"; Rec."Value Added Service Code")
                {
                    ToolTip = 'Specifies the VAS Code';
                }
            }
        }
    }

    internal procedure SetFBFilters(var BETFNValueAddedServAss: Record "BET FN Value Added Serv. Ass.")
    begin
        Rec.Reset();
        Rec.CopyFilters(BETFNValueAddedServAss);
        CurrPage.Update();
    end;
}