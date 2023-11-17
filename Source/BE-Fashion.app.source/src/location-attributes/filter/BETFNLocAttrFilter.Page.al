page 5079405 "BET FN Loc Attr Filter"
{
    Caption = 'Location Attribute Filter';
    DataCaptionExpression = '';
    PageType = StandardDialog;
    SourceTable = "BET FN Loc Attr Filter Buffer";
    SourceTableTemporary = true;
    ApplicationArea = "Basic, Suite";

    layout
    {
        area(Content)
        {
            repeater(Control2)
            {
                ShowCaption = false;
                field(Attribute; Rec.Attribute)
                {
                    TableRelation = "BET FN Location Attribute".Name;
                    ToolTip = 'Specifies the name of the attribute to filter on.';
                }
                field(Value; Rec.Value)
                {
                    AssistEdit = true;
                    ToolTip = 'Specifies the value of the filter. You can use single values or filter expressions, such as >,<,>=,<=,|,, and 1..100.';

                    trigger OnAssistEdit()
                    begin
                        Rec.ValueAssistEdit();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        Rec.SetRange(Value, '');
        Rec.DeleteAll();
    end;
}

