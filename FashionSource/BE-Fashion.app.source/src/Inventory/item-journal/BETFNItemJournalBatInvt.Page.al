/// <summary>
/// [item-journal]
/// Modules: 
/// </summary>
page 5232658 "BET FN Item Journal Bat Invt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Journal Batches';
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
                field("Location Code"; Rec."BET FN Location Code")
                {
                }
                field("Posting Date"; Rec."BET FN Posting Date")
                {
                }
                field("Inventory To Date"; Rec."BET FN Inventory To Date")
                {
                    ToolTip = 'Specifies the Inventory To Date.';
                }
                field("Document No."; Rec."BET FN Document No")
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
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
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
            group("P&osting")
            {
                Caption = 'Posting';
                Image = Post;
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

    local procedure DataCaption(): Text[250]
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

