/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138724 "BET FN Collections List"
{
    // BEDAV USC 07.10.13 Model Status Matrix wieder eingebaut

    ApplicationArea = All;
    Caption = 'Collection Header';
    CardPageID = "BET FN Collection";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Collection Header";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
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
                    Tooltip = 'Delivery Date';
                    Image = Calendar;
                    RunObject = Page "BET FN Collection Delivery Tms";
                    RunPageLink = "Collection Code" = FIELD("No.");
                }
                action("Status Controlling")
                {
                    ApplicationArea = All;
                    Caption = 'Status Controlling';
                    Tooltip = 'Status Controlling';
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

