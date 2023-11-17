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
                    AdvTextMgtTableCatAss_LT: Record "BET FN Adv Txt Mgt Tab Cat";
                    AdvTextMgtTablesCatAss_LP: Page "BET FN Adv Txt Mgt Tabs Assgd";
                begin
                    if Rec."Table No." = 0 then
                        exit;

                    AdvTextMgtTableCatAss_LT.Reset();
                    AdvTextMgtTableCatAss_LT.SetRange("Source Table", Rec."Table No.");
                    AdvTextMgtTablesCatAss_LP.SetSourceTable(Rec."Table No.");
                    AdvTextMgtTablesCatAss_LP.ManageColumns();
                    AdvTextMgtTablesCatAss_LP.SetTableView(AdvTextMgtTableCatAss_LT);
                    AdvTextMgtTablesCatAss_LP.RunModal();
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

    procedure GetTableCaption()
    var
        Object_LT: Record AllObjWithCaption;
    begin
        Clear(TableCaption_G);
        Object_LT.Reset();
        Object_LT.SetRange("Object Type", Object_LT."Object Type"::Table);
        Object_LT.SetRange("Object ID", Rec."Table No.");
        if Object_LT.FindFirst() then
            TableCaption_G := Object_LT."Object Caption";
    end;
}

