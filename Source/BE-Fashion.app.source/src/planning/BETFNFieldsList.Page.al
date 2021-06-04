/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138667 "BET FN Fields List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field(TableNo; Rec.TableNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the TableNo.';
                    Visible = false;
                }
                field(TableName; Rec.TableName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the TableName.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Field Caption"; Rec."Field Caption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Caption.';
                }
                field(FieldName; Rec.FieldName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the FieldName.';
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Len; Rec.Len)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Len.';
                }
                field(Class; Rec.Class)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class.';
                }
                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Enabled.';
                }
                field("Type Name"; Rec."Type Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Name.';
                }
                field(RelationTableNo; Rec.RelationTableNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RelationTableNo.';
                }
                field(RelationFieldNo; Rec.RelationFieldNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RelationFieldNo.';
                }
                field(SQLDataType; Rec.SQLDataType)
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
        Object_LT: Record "AllObjWithCaption";
    begin
        Object_LT.Reset();
        Object_LT.SetRange("Object Type", Object_LT."Object Type"::Table);
        Rec.FilterGroup(2);
        Object_LT.SetFilter("Object ID", Rec.GetFilter(TableNo));
        Rec.FilterGroup(0);
        if Object_LT.FindFirst() then begin
            Object_LT.CalcFields("Object Caption");
            CurrPage.Caption('Tabelle:   ' + Object_LT."Object Caption");
        end;
    end;
}

