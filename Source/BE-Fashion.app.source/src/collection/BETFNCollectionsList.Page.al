/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138724 "BET FN Collections List"
{
    // BEDAV USC 07.10.13 Model Status Matrix wieder eingebaut

    ApplicationArea = All;
    Caption = 'Collections';
    CardPageID = "BET FN Collection";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Collection Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field(Producer; Rec.Producer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer.';
                }
                field("Producer Name"; Rec."Producer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Producer Name.';
                }
                field(Theme; Rec.Theme)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Theme.';
                }
                field("Theme Description"; Rec."Theme Description")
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
    procedure GetSelectionFilter(): Text
    var
        Collection_LT: Record "BET FN Collection Header";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Collection_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForCollection_FN(Collection_LT));
    end;
}

