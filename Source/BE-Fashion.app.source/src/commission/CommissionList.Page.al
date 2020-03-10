page 5079325 "Commission List"
{
    Caption = 'Commission List';
    PageType = List;
    SourceTable = Commission;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Type; Type)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079205; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Commission)
            {
                Caption = 'Commission';
                action(Lines)
                {
                    Caption = 'Lines';
                    Image = ViewDocumentLine;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Commission Lines";
                    RunPageLink = "Commission Code" = FIELD(Code);
                    RunPageMode = View;
                }
            }
        }
    }
}

