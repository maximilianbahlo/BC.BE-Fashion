/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5079339 "BET FN Photo Confirmation"
{

    Caption = 'Photo Confirmation';
    PageType = Card;
    UsageCategory = None;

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

