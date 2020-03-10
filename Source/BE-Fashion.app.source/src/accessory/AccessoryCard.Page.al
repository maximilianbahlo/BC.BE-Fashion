page 5138721 "Accessory Card"
{
    // BEDAV DAN 15.04.2014 Anpassung für FDOC

    Caption = 'Accessory';
    PageType = ListPlus;
    SourceTable = Accessories;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field(Producer; Producer)
                {
                }
                field("Producer Name"; "Producer Name")
                {
                }
                field("Producer Comment"; "Producer Comment")
                {
                }
                field(Class; Class)
                {
                }
                field(Season; Season)
                {
                }
            }
            part(Control1117300020; "Material Description")
            {
                SubPageLink = "Source Code" = FIELD(Code);
                SubPageView = SORTING(Type, "Source Code", "Line No.")
                              WHERE(Type = CONST(Accessoire));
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
        area(navigation)
        {
            group("&Accessory")
            {
                Caption = '&Accessory';
                action("&Producer")
                {
                    Caption = '&Producer';
                    RunObject = Page "Material Producer";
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
                Caption = '&External Attachments';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    RecRef_LRR: RecordRef;
                begin
                    RecRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecRef_LRR);
                end;
            }
        }
    }
}

