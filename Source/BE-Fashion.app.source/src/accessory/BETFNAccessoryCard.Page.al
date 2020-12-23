/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
page 5138721 "BET FN Accessory Card"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Accessory';
    PageType = ListPlus;
    SourceTable = "BET FN Accessory";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field(Producer; Producer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer.';
                }
                field("Producer Name"; "Producer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Name.';
                }
                field("Producer Comment"; "Producer Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Comment.';
                }
                field(Class; Class)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class.';
                }
                field(Season; Season)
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    RecRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecRef_LRR);
                end;
            }
        }
    }
}

