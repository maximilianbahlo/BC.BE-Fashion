/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
page 5407535 "BET FN Inventory Journal Bat"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Inventory Journal Batches';
    DataCaptionExpression = DataCaption();
    PageType = List;
    SourceTable = "Item Journal Batch";
    SourceTableView = where("Template Type" = const("Phys. Inventory"));
    Extensible = true;
    Permissions = tabledata "Item Journal Template" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the No. Series.';
                }
                field("Posting No. Series"; Rec."Posting No. Series")
                {
                    ToolTip = 'Specifies the posting number series.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code.';
                }
                field("Stockout Warning"; Rec."BET FN Stockout Warning")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#34747 Feature is not used in projects and therefore not longer maintained.';
                    ObsoleteTag = '25.1';
                    ToolTip = 'Specifies the Stockout Warning.';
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
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                action("Phys. Inventory Management")
                {
                    Caption = 'Phys. Inventory Management';
                    ToolTip = 'Phys. Inventory Management';
                    Image = ChangeDates;
                    RunObject = page "BET FN Physical Inventory Mgt";
                }
                action("Stocktaking  Depreciation Card")
                {
                    Caption = 'Stocktaking Depreciation Card';
                    ToolTip = 'Stocktaking Depreciation Card';
                    Image = DepreciationBooks;
                    RunObject = page "BET FN Stocktaking Depr Crd";
                }
            }
        }
        area(Processing)
        {
            group("Function")
            {
                Caption = 'Function';
                action("Edit Journal")
                {
                    Caption = 'Edit Journal';
                    ToolTip = 'Edit Journal';
                    Image = OpenJournal;
                    ShortcutKey = 'Return';

                    trigger OnAction()
                    begin
                        ItemJnlMgt.TemplateSelectionFromBatch(Rec);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'Posting';
                action("Test Report")
                {
                    Caption = 'Test Report';
                    ToolTip = 'Test Report';
                    Ellipsis = true;
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint.PrintItemJnlBatch(Rec);
                    end;
                }
                action("P&ost")
                {
                    Caption = 'Post';
                    ToolTip = 'Post';
                    Image = Post;
                    RunObject = codeunit "Item Jnl.-B.Post";
                    ShortcutKey = 'F9';
                }
                action("Post and &Print")
                {
                    Caption = 'Post and Print';
                    ToolTip = 'Post and Print';
                    Image = PostPrint;
                    RunObject = codeunit "Item Jnl.-B.Post+Print";
                    ShortcutKey = 'Shift+F9';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Edit Journal_Promoted"; "Edit Journal")
                {
                }
                actionref("P&ost_Promoted"; "P&ost")
                {
                }
                actionref("Post and &Print_Promoted"; "Post and &Print")
                {
                }
                actionref("Phys. Inventory Management_Promoted"; "Phys. Inventory Management")
                {
                }
                actionref("Stocktaking  Depreciation Card_Promoted"; "Stocktaking  Depreciation Card")
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        Rec.SetRange("Journal Template Name");
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetupNewBatch();
    end;

    trigger OnOpenPage()
    begin
        ItemJnlMgt.OpenJnlBatch(Rec);
    end;

    var
        ItemJnlMgt: Codeunit ItemJnlManagement;
        ReportPrint: Codeunit "Test Report-Print";

    local procedure DataCaption(): Text
    var
        ItemJnlTemplate: Record "Item Journal Template";
    begin
        if not CurrPage.LookupMode() then
            if Rec.GetFilter("Journal Template Name") <> '' then
                if Rec.GetRangeMin("Journal Template Name") = Rec.GetRangeMax("Journal Template Name") then
                    if ItemJnlTemplate.Get(Rec.GetRangeMin("Journal Template Name")) then
                        exit(ItemJnlTemplate.Name + ' ' + ItemJnlTemplate.Description);
    end;
}

