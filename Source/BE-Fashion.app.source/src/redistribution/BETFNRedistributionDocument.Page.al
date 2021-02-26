/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079270 "BET FN Redistribution Document"
{

    Caption = 'Redistribution Document';
    DataCaptionFields = "No.";
    PageType = Document;
    SourceTable = "BET FN Redistribution Document";
    UsageCategory = None;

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
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Redistribution Date"; Rec."Redistribution Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Redistribution Date.';
                        Importance = Promoted;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Importance = Promoted;
                    }
                    field("No. of Items"; Rec."No. of Items")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Items.';
                    }
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                        Importance = Promoted;
                    }
                }
                group(Control1117300005)
                {
                    ShowCaption = false;
                    field("Warehouse redistributed"; Rec."Warehouse redistributed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Warehouse is redistributed.';
                    }
                    field("Surplus redistributed"; Rec."Surplus redistributed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Surplus is redistributed.';
                    }
                    field("Branches redistributed"; Rec."Branches redistributed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Branches will be redistributed.';
                    }
                    field("Surplus fetch back"; Rec."Surplus fetch back")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Surpluses are fetched back.';
                    }
                }
            }
            part(RedistrSubform; "BET FN Redistribution Item")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Item No.");
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = RedistrSubform;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = RedistrSubform;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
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
            group("Re&distribution")
            {
                Caption = 'Re&distribution';
                action("&All Redistributions")
                {
                    ApplicationArea = All;
                    Caption = '&All Redistributions';
                    Tooltip = 'All Redistributions';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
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
                    ApplicationArea = All;
                    Caption = '&Ranking';
                    Tooltip = 'Ranking';
                    Image = BOMLevel;

                    trigger OnAction()
                    begin
                        CurrPage.RedistrSubform.Page.ShowRanking();
                    end;
                }
                action("&Variants")
                {
                    ApplicationArea = All;
                    Caption = '&Variants';
                    Tooltip = '&Variants';
                    Image = ItemVariant;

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
                    ApplicationArea = All;
                    Caption = 'Prepare Redistribution';
                    Tooltip = 'Prepare Redistribution';
                    Ellipsis = true;
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedOnly = true;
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
                    ApplicationArea = All;
                    Caption = '&Redistribution Document';
                    Tooltip = '&Redistribution Document';
                    Ellipsis = true;
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "BET FN Redistribution Document";
                }
            }
        }
        area(reporting)
        {
        }
    }

    var
        PrepareRedistribution_GR: Report "BET FN Prepare Redistribution";
}

