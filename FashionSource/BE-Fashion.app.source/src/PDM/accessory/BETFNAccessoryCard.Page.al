/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
page 5138721 "BET FN Accessory Card"
{
    Caption = 'Accessory';
    PageType = ListPlus;
    SourceTable = "BET FN Accessory";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field(Producer; Rec.Producer)
                {
                }
                field("Producer Name"; Rec."Producer Name")
                {
                }
                field("Producer Comment"; Rec."Producer Comment")
                {
                }
                field(Class; Rec.Class)
                {
                }
                field(Season; Rec.Season)
                {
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
                    ToolTip = 'Open the Producer.';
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
                ToolTip = 'Open External Attachments.';
                Image = Attachments;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecordRef);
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