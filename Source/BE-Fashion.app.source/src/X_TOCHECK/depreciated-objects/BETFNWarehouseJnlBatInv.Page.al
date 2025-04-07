/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
page 5232660 "BET FN Warehouse Jnl Bat Inv"
{
    // Fashion WHS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Whse. Journal Batches Inventory';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Warehouse Journal Batch";
    ObsoleteState = Pending;
    ObsoleteReason = 'This page is no longer used.';
    ObsoleteTag = '25.3';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                    ToolTip = 'Specifies the Journal Template Name.';
                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the Name.';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the Description.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the Reason Code.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the No. Series.';
                }
                field("Registering No. Series"; Rec."Registering No. Series")
                {
                    Caption = 'Registering No. Series';
                    ToolTip = 'Specifies the Registering No. Series.';
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    Caption = 'Assigned User ID';
                    ToolTip = 'Specifies the Assigned User ID.';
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
                Image = OpenJournal;
                ShortcutKey = 'Return';
                ToolTip = 'Edit Journal';

                trigger OnAction()
                var
                    WHSPostMgt_LC: Codeunit "BET FN Whse Posting Mgt";
                begin
                    WHSPostMgt_LC.WhseTemplateSelectionFromBatch(Rec);
                end;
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
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //!!SetupNewBatch;
    end;

    trigger OnOpenPage()
    var
        WarehouseJournalTemplate_LT: Record "Warehouse Journal Template";
        TemplateFilter_L: Code[20];
    begin
        // Fashion WHS...
        WarehouseJournalTemplate_LT.Reset();
        WarehouseJournalTemplate_LT.SetRange(Type, WarehouseJournalTemplate_LT.Type::"Physical Inventory");
        if WarehouseJournalTemplate_LT.FindSet(false) then
            repeat
                TemplateFilter_L := CopyStr(TemplateFilter_L + WarehouseJournalTemplate_LT.Name + '|', 1, MaxStrLen(TemplateFilter_L));

            until WarehouseJournalTemplate_LT.Next() = 0;
        if StrLen(TemplateFilter_L) > 0 then
#pragma warning disable AA0139
            TemplateFilter_L := CopyStr(TemplateFilter_L, 1, StrLen(TemplateFilter_L) - 1);
#pragma warning restore AA0139

        Rec.SetFilter("Journal Template Name", StrSubstNo('=%1', TemplateFilter_L));
    end;
}

