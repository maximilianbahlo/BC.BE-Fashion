/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138726 "BET FN Collection"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Collection';
    PageType = ListPlus;
    SourceTable = "BET FN Collection Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Brand Code"; "Brand Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand Code.';
                }
                field(Theme; Theme)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Theme.';
                }
                field("Theme Description"; "Theme Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Theme Description.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Program"; "Program")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Program.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
            }
            part(MainwareGroupSub; "BET FN Collection Line Gr Subp")
            {
                ApplicationArea = All;
                Caption = 'Inits';
                SubPageLink = "Collection No." = FIELD("No.");
            }
            part(ItemSub; "BET FN Collection Ln Item Subp")
            {
                ApplicationArea = All;
                Caption = 'Prototypes';
                SubPageLink = "BET FN Collection" = FIELD("No.");
            }
            group(Details)
            {
                Caption = 'Details';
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
            group("&Collection")
            {
                Caption = '&Collection';
                action("Delivery Date")
                {
                    ApplicationArea = All;
                    Caption = 'Delivery Date';
                    Tooltip = 'Show Collection Delivery Terms';
                    Image = Calendar;
                    RunObject = Page "BET FN Collection Delivery Tms";
                    RunPageLink = "Collection Code" = FIELD("No.");
                }
                action("Status Controlling")
                {
                    ApplicationArea = All;
                    Caption = 'Status Controlling';
                    Tooltip = 'Show Status Controlling';
                    Image = Status;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ModelStatusMatrix_LP: Page "BET FN Model Status Matrix";
                    begin
                        ModelStatusMatrix_LP.DefCollection("No.");
                        ModelStatusMatrix_LP.RunModal();
                        Clear(ModelStatusMatrix_LP);
                    end;
                }
            }
        }
    }
}

