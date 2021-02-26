/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407561 "BET FN Table Translations Tab"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Table Translations Table';
    PageType = List;
    SourceTable = "BET FN Table Translation";
    SourceTableView = WHERE("Line Type" = CONST("Table ID"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table ID.';
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Code 2"; Rec."Code 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code 2.';
                }
                field("Code 3"; Rec."Code 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code 3.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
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
    }

    trigger OnAfterGetRecord()
    var
        Filter_L: Text[1024];
    begin
        Filter_L := Rec.GetFilter(Code);

        if Filter_L = '' then begin
            Rec.FilterGroup(2);
            Filter_L := Rec.GetFilter(Code);
            Rec.FilterGroup(0);
        end;

        CurrPage.Editable := Filter_L <> '';
    end;
}

