/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5407889 "BET FN Collection Card"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Collection';
    PageType = Card;
    SourceTable = "BET FN Collection Header";
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                }
                field("Brand Code"; Rec."Brand Code")
                {
                }
                field(Theme; Rec.Theme)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
                    ObsoleteTag = '28.1';
                    Visible = false;
                }
                field("Theme Description"; Rec."Theme Description")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
                    ObsoleteTag = '28.1';
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                }
                field("Program"; Rec."Program")
                {
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
            }
            part(MainwareGroupSub; "BET FN Collection Line Gr Subp")
            {
                Caption = 'Inits';
                SubPageLink = "Collection No." = field("No.");
            }
            part(ItemSub; "BET FN Collection Ln Item Subp")
            {
                Caption = 'Prototypes';
                SubPageLink = "BET FN Collection" = field("No.");
            }
            group(Details)
            {
                Caption = 'Details';
                field(Producer; Rec.Producer)
                {
                }
                field("Producer Name"; Rec."Producer Name")
                {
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
        area(Processing)
        {
            group(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action("Release Status")
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    ToolTip = 'Setzt den Status auf Released.';
                    Image = ReleaseDoc;
                    Enabled = Rec.Status = Rec.Status::Open;

                    trigger OnAction()
                    begin
                        Rec.PerformManualRelease();
                        CurrPage.Update(false);
                    end;
                }
                action("Reopen Status")
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    ToolTip = 'Setzt den Status auf Open.';
                    Image = ReOpen;
                    Enabled = Rec.Status = Rec.Status::Released;

                    trigger OnAction()
                    begin
                        Rec.Reopen();
                        CurrPage.Update(false);
                    end;
                }
            }

            action("Visual Overview")
            {
                Caption = 'Visual Overview';
                Image = View;
                ApplicationArea = All;
                ToolTip = 'Opens a visual overview of the items associated with this collection.';

                trigger OnAction()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    VisualDocSortingBy: Enum "Visual Doc. Sorting By";
                begin
                    VisualDocMgt.ShowVisualDocOverview(Database::"BET FN Collection Header", 0, Rec."No.", VisualDocSortingBy::" ");
                end;
            }
        }
        area(Navigation)
        {
            group("&Collection")
            {
                action("Delivery Date")
                {
                    Caption = 'Delivery Date';
                    ToolTip = 'Show Collection Delivery Terms';
                    Image = Calendar;
                    RunObject = page "BET FN Collection Delivery Tms";
                    RunPageLink = "Collection Code" = field("No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(ReleaseStatus_Promoted; "Release Status")
                {
                }
                actionref(ReopenStatus_Promoted; "Reopen Status")
                {
                }
                actionref(VisualOverview_Promoted; "Visual Overview")
                {
                }
                actionref("Delivery Date_Promoted"; "Delivery Date")
                {
                }
            }
        }
    }
}

