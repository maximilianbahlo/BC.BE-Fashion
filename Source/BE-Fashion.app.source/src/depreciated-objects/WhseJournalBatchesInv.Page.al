page 5232660 "Whse. Journal Batches Inv."
{
    // Fashion WHS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Whse. Journal Batches Inventory';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Warehouse Journal Batch";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Journal Template Name"; "Journal Template Name")
                {
                    ApplicationArea = All;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                }
                field("Registering No. Series"; "Registering No. Series")
                {
                    ApplicationArea = All;
                }
                field("Assigned User ID"; "Assigned User ID")
                {
                    ApplicationArea = All;
                    Visible = false;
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
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Edit Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Journal';
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Return';

                trigger OnAction()
                var
                    WHSPostMgt_LC: Codeunit "WHS Post Mgt.";
                begin
                    WHSPostMgt_LC.WhseTemplateSelectionFromBatch(Rec);
                end;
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
        if WarehouseJournalTemplate_LT.FindSet(false, false) then
            repeat
                TemplateFilter_L := TemplateFilter_L + WarehouseJournalTemplate_LT.Name + '|';

            until WarehouseJournalTemplate_LT.Next() = 0;
        if StrLen(TemplateFilter_L) > 0 then
            TemplateFilter_L := CopyStr(TemplateFilter_L, 1, StrLen(TemplateFilter_L) - 1);

        SetFilter("Journal Template Name", StrSubstNo('=%1', TemplateFilter_L));
        // ...Fashion WHS
    end;
}

