/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
page 5138721 "BET FN Accessory Card"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]

    Caption = 'Accessory';
    PageType = ListPlus;
    SourceTable = "BET FN Accessory";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
                field(Producer; Rec.Producer)
                {
                    ToolTip = 'Specifies the Producer.';
                }
                field("Producer Name"; Rec."Producer Name")
                {
                    ToolTip = 'Specifies the Producer Name.';
                }
                field("Producer Comment"; Rec."Producer Comment")
                {
                    ToolTip = 'Specifies the Producer Comment.';
                }
                field(Class; Rec.Class)
                {
                    ToolTip = 'Specifies the Class.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
            }
            part(Control1117300020; "BET FN Material Description")
            {
                SubPageLink = "Source Code" = field(Code);
                SubPageView = sorting(Type, "Source Code", "Line No.")
                              where(Type = const(Accessoire));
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
        area(Navigation)
        {
            group("&Accessory")
            {
                Caption = 'Accessory';
                action("&Producer")
                {
                    Caption = 'Producer';
                    ToolTip = 'Producer';
                    Image = Production;
                    RunObject = page "BET FN Material Producer";
                    RunPageLink = Type = const(Accessoire),
                                  Code = field(Code);
                    RunPageView = sorting(Type, Code, "Start Date");
                }
            }
        }
        area(Processing)
        {
            action("&External Attachments")
            {
                Caption = 'External Attachments';
                ToolTip = 'External Attachments';
                Image = Attachments;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    RecRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecRef_LRR);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&External Attachments_Promoted"; "&External Attachments")
                {
                }
            }
        }
    }
}

