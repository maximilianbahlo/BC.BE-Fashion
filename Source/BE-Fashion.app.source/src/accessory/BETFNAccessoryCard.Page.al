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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field(Producer; Rec.Producer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer.';
                }
                field("Producer Name"; Rec."Producer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Name.';
                }
                field("Producer Comment"; Rec."Producer Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Comment.';
                }
                field(Class; Rec.Class)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
            }
            part(Control1117300020; "BET FN Material Description")
            {
                ApplicationArea = All;
                SubPageLink = "Source Code" = FIELD(Code);
                SubPageView = SORTING(Type, "Source Code", "Line No.")
                              WHERE(Type = CONST(Accessoire));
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
        area(navigation)
        {
            group("&Accessory")
            {
                Caption = '&Accessory';
                action("&Producer")
                {
                    ApplicationArea = All;
                    Caption = '&Producer';
                    Tooltip = '&Producer';
                    Image = Production;
                    RunObject = Page "BET FN Material Producer";
                    RunPageLink = Type = CONST(Accessoire),
                                  Code = FIELD(Code);
                    RunPageView = SORTING(Type, Code, "Start Date");
                }
            }
        }
        area(processing)
        {
            action("&External Attachments")
            {
                ApplicationArea = All;
                Caption = '&External Attachments';
                Tooltip = '&External Attachments';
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

