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
                }
                field("Theme Description"; Rec."Theme Description")
                {
                }
                field(Season; Rec.Season)
                {
                }
                field("Program"; Rec."Program")
                {
                }
                field(Status; Rec.Status)
                {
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
        area(Navigation)
        {
            group("&Collection")
            {
                Caption = 'Collection';
                action("Delivery Date")
                {
                    Caption = 'Delivery Date';
                    ToolTip = 'Show Collection Delivery Terms';
                    Image = Calendar;
                    RunObject = page "BET FN Collection Delivery Tms";
                    RunPageLink = "Collection Code" = field("No.");
                }
                action("Status Controlling")
                {
                    Caption = 'Status Controlling';
                    ToolTip = 'Show Status Controlling';
                    Image = Status;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '113 Pending removal - ProcessChain (27.0)';
                    ObsoleteTag = '25.4';

                    trigger OnAction()
                    var
                        ModelStatusMatrix_LP: Page "BET FN Model Status Matrix";
                    begin
                        ModelStatusMatrix_LP.DefCollection(Rec."No.");
                        ModelStatusMatrix_LP.RunModal();
                        Clear(ModelStatusMatrix_LP);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref("Status Controlling_Promoted"; "Status Controlling")
#pragma warning restore AL0432
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '113 Pending removal - ProcessChain (27.0)';
                    ObsoleteTag = '25.4';
                }
            }
        }
    }
}

