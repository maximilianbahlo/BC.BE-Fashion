page 5079270 "Redistribution Document"
{
    Caption = 'Redistribution Document';
    DataCaptionFields = "No.";
    PageType = Document;
    SourceTable = "Redistribution Document";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300006)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Redistribution Date"; "Redistribution Date")
                    {
                        Importance = Promoted;
                    }
                    field(Description; Description)
                    {
                        Importance = Promoted;
                    }
                    field("No. of Items"; "No. of Items")
                    {
                    }
                    field(Status; Status)
                    {
                        Importance = Promoted;
                    }
                }
                group(Control1117300005)
                {
                    ShowCaption = false;
                    field("Warehouse redistributed"; "Warehouse redistributed")
                    {
                    }
                    field("Surplus redistributed"; "Surplus redistributed")
                    {
                    }
                    field("Branches redistributed"; "Branches redistributed")
                    {
                    }
                    field("Surplus fetch back"; "Surplus fetch back")
                    {
                    }
                }
            }
            part(RedistrSubform; "Redistribution Item")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Item No.");
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "Item Picture Part")
            {
                Provider = RedistrSubform;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                Provider = RedistrSubform;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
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
            group("Re&distribution")
            {
                Caption = 'Re&distribution';
                action("&All Redistributions")
                {
                    Caption = '&All Redistributions';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CurrPage.RedistrSubform.Page.ShowAllRedistributions();
                    end;
                }
            }
            group("&Line")
            {
                Caption = '&Line';
                action("&Ranking")
                {
                    Caption = '&Ranking';

                    trigger OnAction()
                    begin
                        CurrPage.RedistrSubform.Page.ShowRanking();
                    end;
                }
                action("&Variants")
                {
                    Caption = '&Variants';

                    trigger OnAction()
                    begin
                        CurrPage.RedistrSubform.Page.ShowVariant();
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Prepare Redistribution")
                {
                    Caption = 'Prepare Redistribution';
                    Ellipsis = true;
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        PrepareRedistribution_GR.DefDoc(Rec);
                        PrepareRedistribution_GR.RunModal();
                        Clear(PrepareRedistribution_GR);
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
                action("&Redistribution Document")
                {
                    Caption = '&Redistribution Document';
                    Ellipsis = true;
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Redistribution Document";
                }
            }
        }
        area(reporting)
        {
        }
    }

    var
        PrepareRedistribution_GR: Report "Prepare Redistribution";
}

