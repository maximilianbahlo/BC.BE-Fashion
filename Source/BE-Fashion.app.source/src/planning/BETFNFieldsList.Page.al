/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138667 "BET FN Fields List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the TableNo.';
                    Visible = false;
                }
                field(TableName; TableName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the TableName.';
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Field Caption"; "Field Caption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Caption.';
                }
                field(FieldName; FieldName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the FieldName.';
                    Visible = false;
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Len; Len)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Len.';
                }
                field(Class; Class)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class.';
                }
                field(Enabled; Enabled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Enabled.';
                }
                field("Type Name"; "Type Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Name.';
                }
                field(RelationTableNo; RelationTableNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RelationTableNo.';
                }
                field(RelationFieldNo; RelationFieldNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RelationFieldNo.';
                }
                field(SQLDataType; SQLDataType)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SQLDataType.';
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

