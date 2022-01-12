/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594074 "BET FN Value Added Serv Ass Lt"
{
    // version FN,VAS

    Caption = 'Value Added Services';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Value Added Serv. Ass.";
    SourceTableView = sorting(Sequence);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Value Added Service Code"; Rec."Value Added Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Value Added Service Code.';
                }
                field("VAS Description"; Rec."VAS Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAS Description.';
                }
            }
        }
    }

    actions
    {
    }

}

