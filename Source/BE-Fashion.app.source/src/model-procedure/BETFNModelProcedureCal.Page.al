/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138688 "BET FN Model Procedure Cal"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Model Procedur Calender';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Model Procedure Line";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item_LT.Description"; Item_LT.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Caption = 'Description';
                    Editable = false;
                }
                field("Description 2"; Item_LT."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Caption = 'Description 2';
                    Editable = false;
                    Visible = false;
                }
                field("Task Code"; Rec."Task Code")
                {
                    ToolTip = 'Specifies the Task Code.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Preparation Date"; Rec."Preparation Date")
                {
                    ToolTip = 'Specifies the Preparation Date.';
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                }
            }
        }
        area(FactBoxes)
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
        if not Item_LT.Get(Rec."Item No.") then
            Item_LT.Init();
    end;

    var
        Item_LT: Record Item;
}

