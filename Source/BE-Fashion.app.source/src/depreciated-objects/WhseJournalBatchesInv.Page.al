page 5232660 "Whse. Journal Batches Inv."
{
    // Fashion WHS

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
                }
                field(Name; Name)
                {
                }
                field(Description; Description)
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Reason Code"; "Reason Code")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Registering No. Series"; "Registering No. Series")
                {
                }
                field("Assigned User ID"; "Assigned User ID")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            action("Edit Journal")
            {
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

