/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138726 "BET FN Collection"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Collection';
    PageType = ListPlus;
    SourceTable = "BET FN Collection Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Brand Code"; Rec."Brand Code")
                {
                    ToolTip = 'Specifies the Brand Code.';
                }
                field(Theme; Rec.Theme)
                {
                    ToolTip = 'Specifies the Theme.';
                }
                field("Theme Description"; Rec."Theme Description")
                {
                    ToolTip = 'Specifies the Theme Description.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Program"; Rec."Program")
                {
                    ToolTip = 'Specifies the Program.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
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
                    ToolTip = 'Specifies the Producer.';
                }
                field("Producer Name"; Rec."Producer Name")
                {
                    ToolTip = 'Specifies the Producer Name.';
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

                actionref("Status Controlling_Promoted"; "Status Controlling")
                {
                }
            }
        }
    }
}

