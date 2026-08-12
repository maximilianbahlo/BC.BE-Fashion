/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138724 "BET FN Collections List"
{
    AccessByPermission = tabledata "BET FN Collection Header" = R;
    ApplicationArea = All;
    Caption = 'Collections';
    CardPageId = "BET FN Collection Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Collection Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Collection Header" = r;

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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
                    ObsoleteTag = '26.0';

                    trigger OnAction()
                    var
                        ModelStatusMatrix_LP: Page "BET FN Model Status Matrix";
                    begin
                        ModelStatusMatrix_LP.DefCollection(Rec."No.");
                        ModelStatusMatrix_LP.RunModal();
                        Clear(ModelStatusMatrix_LP);
                    end;
                }
                action("Process Chain Status Tasks Matrix")
                {
                    Caption = 'Process Chain Status Tasks Matrix by Item';
                    ToolTip = 'Process Chain Status Tasks Matrix by Item';
                    Image = Status;

                    trigger OnAction()
                    var
                        BETFNPrChTasksbyItemCrd: Page "Proc Chain Tasks by Item Crd";
                    begin
                        BETFNPrChTasksbyItemCrd.SetCollectionAsFilter(Rec."No.");
                        BETFNPrChTasksbyItemCrd.RunModal();
                        Clear(BETFNPrChTasksbyItemCrd);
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
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
                    ObsoleteTag = '26.0';
                }
                actionref("Process_Chain_Status_Tasks_Matrix_Promoted"; "Process Chain Status Tasks Matrix")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
                    ObsoleteTag = '26.0';
                }
#pragma warning restore AL0432
            }
        }
    }
    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        Collection: Record "BET FN Collection Header";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Collection);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(Collection, Collection.FieldNo("No.")));
    end;
}

