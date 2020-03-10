page 5407561 "Table Translations Table"
{
    // BE.Commerce

    Caption = 'Table Translations Table';
    PageType = List;
    SourceTable = "Table Translation";
    SourceTableView = WHERE("Line Type" = CONST("Table ID"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Table ID"; "Table ID")
                {
                }
                field("Code"; Code)
                {
                }
                field("Code 2"; "Code 2")
                {
                }
                field("Code 3"; "Code 3")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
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
        Filter_L := GetFilter(Code);

        if Filter_L = '' then begin
            FilterGroup(2);
            Filter_L := GetFilter(Code);
            FilterGroup(0);
        end;

        CurrPage.Editable := Filter_L <> '';
    end;
}

