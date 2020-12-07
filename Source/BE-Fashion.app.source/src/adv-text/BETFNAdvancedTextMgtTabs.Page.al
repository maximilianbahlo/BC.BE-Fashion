/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232640 "BET FN Advanced Text Mgt Tabs"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Text Management Tables';
    PageType = List;
    SourceTable = "BET FN Advanced Text Mgt Tab";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Table No."; "Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(TableCaption; TableCaption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table Caption.';
                    Caption = 'Table Caption';
                    Editable = false;
                    Enabled = false;
                }
                field(Sale; Sale)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sale.';
                }
                field(Purchase; Purchase)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase.';
                }
                field(Service; Service)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Service.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079208; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(TextCategories)
            {
                ApplicationArea = All;
                Caption = 'Text Categories';
                Tooltip = 'Text Categories';
                Image = CheckDuplicates;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Advanced Text Mgt Cats";
            }
            action(AssignTextCategories)
            {
                ApplicationArea = All;
                Caption = 'Assign Text Categories';
                Tooltip = 'Assign Text Categories';
                Image = AssemblyBOM;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    AdvTextMgtTableCatAss_LT: Record "BET FN Adv Txt Mgt Tab Cat";
                    AdvTextMgtTablesCatAss_LP: Page "BET FN Adv Txt Mgt Tabs Assgd";
                begin
                    if "Table No." = 0 then
                        exit;

                    AdvTextMgtTableCatAss_LT.Reset();
                    AdvTextMgtTableCatAss_LT.SetRange("Source Table", "Table No.");
                    AdvTextMgtTablesCatAss_LP.SetSourceTable("Table No.");
                    AdvTextMgtTablesCatAss_LP.ManageColumns();
                    AdvTextMgtTablesCatAss_LP.SetTableView(AdvTextMgtTableCatAss_LT);
                    AdvTextMgtTablesCatAss_LP.RunModal();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetTableCaption();
    end;

    var
        TableCaption_G: Text[250];

    [Scope('OnPrem')]
    procedure GetTableCaption()
    var
        Object_LT: Record "Object";
    begin
        Clear(TableCaption_G);
        Object_LT.Reset();
        Object_LT.SetRange(Type, Object_LT.Type::Table);
        Object_LT.SetRange(ID, "Table No.");
        if Object_LT.FindFirst() then begin
            Object_LT.CalcFields(Caption);
            TableCaption_G := Object_LT.Caption;
        end;
    end;
}

