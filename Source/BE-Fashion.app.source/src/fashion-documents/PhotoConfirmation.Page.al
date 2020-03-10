page 5079339 "Photo Confirmation"
{
    Caption = 'Photo Confirmation';
    PageType = Card;

    layout
    {
        area(content)
        {
        }
    }

    actions
    {
    }

    var
        PathText_G: Text[250];

    [Scope('OnPrem')]
    procedure ParamTrans(PathPar_P: Text[250])
    begin
        PathText_G := PathPar_P;
    end;
}

