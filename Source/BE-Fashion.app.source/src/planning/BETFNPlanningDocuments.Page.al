/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138643 "BET FN Planning Documents"
{
    ApplicationArea = All;
    Caption = 'Planning Documents';
    CardPageID = "BET FN Planning Document";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Document";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                #pragma warning disable AL0432
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                    Editable = false;
                }
                #pragma warning restore AL0432
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Financial Year"; Rec."Financial Year")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Financial Year.';
                }
                field("Planning Type"; Rec."Planning Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Type.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Is Copy"; Rec."Is Copy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Is Copy.';
                }
                field("Copy From Document No."; Rec."Copy From Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Copy From Document No.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

