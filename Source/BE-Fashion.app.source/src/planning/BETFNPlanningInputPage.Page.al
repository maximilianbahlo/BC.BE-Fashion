/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138661 "BET FN Planning Input Page"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning Input Page';

    layout
    {
        area(content)
        {
            field(InputText; InputText_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the InputText.';
                Caption = 'Input';
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Caption(Description_G);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        InputMustNotBeMptyErr: Label 'Input must not be empty.';
    begin
        if (CloseAction = Action::OK) and (InputText_G = '') then
            Error(InputMustNotBeMptyErr);
    end;

    var
        InputText_G: Text;
        Description_G: Text;

    [Scope('OnPrem')]
    procedure SetPageDescription(Description_P: Text)
    begin
        Description_G := Description_P;
    end;

    [Scope('OnPrem')]
    procedure GetInputText(): Text
    begin
        exit(InputText_G);
    end;
}

