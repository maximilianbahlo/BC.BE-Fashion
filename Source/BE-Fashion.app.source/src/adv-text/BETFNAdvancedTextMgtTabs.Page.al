/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232640 "BET FN Advanced Text Mgt Tabs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management Tables';
    PageType = List;
    SourceTable = "BET FN Advanced Text Mgt Tab";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Table No."; Rec."Table No.")
                {
                    ToolTip = 'Specifies the Table No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(TableCaption; TableCaption_G)
                {
                    ToolTip = 'Specifies the Table Caption.';
                    Caption = 'Table Caption';
                    Editable = false;
                    Enabled = false;
                }
                field(Sale; Rec.Sale)
                {
                    ToolTip = 'Specifies the Sale.';
                }
                field(Purchase; Rec.Purchase)
                {
                    ToolTip = 'Specifies the Purchase.';
                }
                field(Service; Rec.Service)
                {
                    ToolTip = 'Specifies the Service.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Links)
            {
            }
            systempart(Control5079208; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TextCategories)
            {
                Caption = 'Text Categories';
                ToolTip = 'Text Categories';
                Image = CheckDuplicates;
                RunObject = page "BET FN Advanced Text Mgt Cats";
            }
            action(AssignTextCategories)
            {
                Caption = 'Assign Text Categories';
                ToolTip = 'Assign Text Categories';
                Image = AssemblyBOM;

                trigger OnAction()
                var
                    BETFNAdvTxtMgtTabCat: Record "BET FN Adv Txt Mgt Tab Cat";
                    BETFNAdvTxtMgtTabsAssgd: Page "BET FN Adv Txt Mgt Tabs Assgd";
                begin
                    if Rec."Table No." = 0 then
                        exit;

                    BETFNAdvTxtMgtTabCat.Reset();
                    BETFNAdvTxtMgtTabCat.SetRange("Source Table", Rec."Table No.");
                    BETFNAdvTxtMgtTabsAssgd.SetSourceTable(Rec."Table No.");
                    BETFNAdvTxtMgtTabsAssgd.ManageColumns();
                    BETFNAdvTxtMgtTabsAssgd.SetTableView(BETFNAdvTxtMgtTabCat);
                    BETFNAdvTxtMgtTabsAssgd.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(TextCategories_Promoted; TextCategories)
                {
                }
                actionref(AssignTextCategories_Promoted; AssignTextCategories)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetTableCaption();
    end;

    var
        TableCaption_G: Text[250];

    /// <summary>
    /// Get Table Caption.
    /// </summary>
    procedure GetTableCaption()
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        Clear(TableCaption_G);
        AllObjWithCaption.Reset();
        AllObjWithCaption.SetRange("Object Type", AllObjWithCaption."Object Type"::Table);
        AllObjWithCaption.SetRange("Object ID", Rec."Table No.");
        if AllObjWithCaption.FindFirst() then
            TableCaption_G := AllObjWithCaption."Object Caption";
    end;
}

