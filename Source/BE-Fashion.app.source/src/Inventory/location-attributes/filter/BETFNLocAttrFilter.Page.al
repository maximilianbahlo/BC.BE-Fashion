page 5079405 "BET FN Loc Attr Filter"
{
    Caption = 'Location Attribute Filter';
    DataCaptionExpression = '';
    PageType = List;
    SourceTable = "BET FN Loc Attr Filter Buffer";
    SourceTableTemporary = true;
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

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
                }
                field(Value; Rec.Value)
                {
                    AssistEdit = true;
                    trigger OnAssistEdit()
                    begin
                        Rec.ValueAssistEdit();
                    end;
                }
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        Rec.SetRange(Value, '');
        Rec.DeleteAll();
    end;
}

