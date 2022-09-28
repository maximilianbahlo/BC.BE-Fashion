/// <summary>
/// Displays every shipping agent label request.
/// 
/// Modules: [shipping-agent-label] 
/// </summary>
page 5079416 "BET FN Shipping Agt Lbl Entry"
{
    ApplicationArea = All;
    Caption = 'Shipping Agent Label Entry';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Shipping Agt Lbl Entry";
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Shipping Agent"; Rec."Shipping Agent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent.';
                }
                field("HTTP Status Code"; Rec."HTTP Status Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the HTTP status code.';
                }
                field(Successful; Rec.Successful)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the request was successful.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DownloadXml)
            {
                ApplicationArea = All;
                Caption = 'Download Xml';
                ToolTip = 'Downloads the xml files as a .zip.';
                Ellipsis = true;
                Image = Export;

                trigger OnAction()
                var
                    BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
                begin
                    BETFNShpgAgtLblMgt.DownloadFile(Rec);
                end;
            }
        }
    }
}

