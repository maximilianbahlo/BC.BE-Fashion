/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138724 "BET FN Collections List"
{
    // BEDAV USC 07.10.13 Model Status Matrix wieder eingebaut

    ApplicationArea = All;
    Caption = 'Collections';
    CardPageId = "BET FN Collection";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Collection Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Season; Rec.Season)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Producer; Rec.Producer)
                {
                }
                field("Producer Name"; Rec."Producer Name")
                {
                }
                field(Theme; Rec.Theme)
                {
                }
                field("Theme Description"; Rec."Theme Description")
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
                    ToolTip = 'Delivery Date';
                    Image = Calendar;
                    RunObject = page "BET FN Collection Delivery Tms";
                    RunPageLink = "Collection Code" = field("No.");
                }
                action("Status Controlling")
                {
                    Caption = 'Status Controlling';
                    ToolTip = 'Status Controlling';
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
    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        Collection_LT: Record "BET FN Collection Header";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Collection_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForCollection_FN(Collection_LT));
    end;
}

