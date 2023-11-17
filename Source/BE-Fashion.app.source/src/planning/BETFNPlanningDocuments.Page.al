/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138643 "BET FN Planning Documents"
{
    ApplicationArea = All;
    Caption = 'Planning Documents';
    CardPageId = "BET FN Planning Document";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Document";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
#pragma warning disable AL0432
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                    Visible = false;
                    Editable = false;
                }
#pragma warning restore AL0432
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Financial Year"; Rec."Financial Year")
                {
                    ToolTip = 'Specifies the Financial Year.';
                }
                field("Planning Type"; Rec."Planning Type")
                {
                    ToolTip = 'Specifies the Planning Type.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Is Copy"; Rec."Is Copy")
                {
                    ToolTip = 'Specifies the Is Copy.';
                }
                field("Copy From Document No."; Rec."Copy From Document No.")
                {
                    ToolTip = 'Specifies the Copy From Document No.';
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
}

