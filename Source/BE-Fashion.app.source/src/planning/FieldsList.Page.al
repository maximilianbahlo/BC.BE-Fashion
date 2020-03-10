page 5138667 "Fields List"
{
    Caption = 'Fields List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Field";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(TableNo; TableNo)
                {
                    Visible = false;
                }
                field(TableName; TableName)
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                }
                field("Field Caption"; "Field Caption")
                {
                }
                field(FieldName; FieldName)
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                }
                field(Len; Len)
                {
                }
                field(Class; Class)
                {
                }
                field(Enabled; Enabled)
                {
                }
                field("Type Name"; "Type Name")
                {
                }
                field(RelationTableNo; RelationTableNo)
                {
                }
                field(RelationFieldNo; RelationFieldNo)
                {
                }
                field(SQLDataType; SQLDataType)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        Object_LT: Record "Object";
    begin
        Object_LT.Reset();
        Object_LT.SetRange(Type, Object_LT.Type::Table);
        FilterGroup := 2;
        Object_LT.SetFilter(ID, GetFilter(TableNo));
        FilterGroup := 0;
        if Object_LT.FindFirst() then begin
            Object_LT.CalcFields(Caption);
            CurrPage.Caption('Tabelle:   ' + Object_LT.Caption);
        end;
    end;
}

