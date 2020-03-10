page 5138688 "Model Procedure Calender"
{
    Caption = 'Model Procedur Calender';
    Editable = false;
    PageType = List;
    SourceTable = "Model Procedure Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Due Date"; "Due Date")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item_LT.Description"; Item_LT.Description)
                {
                    Caption = 'Description';
                    Editable = false;
                }
                field("Description 2"; Item_LT."Description 2")
                {
                    Caption = 'Description 2';
                    Editable = false;
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                }
                field(Status; Status)
                {
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("Preparation Date"; "Preparation Date")
                {
                    Visible = false;
                }
                field(Responsibility; Responsibility)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if not Item_LT.Get("Item No.") then
            Item_LT.Init();
    end;

    var
        Item_LT: Record Item;
}

