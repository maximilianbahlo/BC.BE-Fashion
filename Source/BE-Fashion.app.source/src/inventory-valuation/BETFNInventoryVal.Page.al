/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594081 "BET FN Inventory Val."
{
    // version FN,LB

    Caption = 'Inventory Valuation';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "BET FN Inventory Val. Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Status.';
                }
                field(AgingType; Rec."Aging Type")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the Aging Type.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ReferenceDate; Rec."Reference Date")
                {
                    ToolTip = 'Specifies the Reference Date.';
                }
                field(ReferenceSeason; Rec."Reference Season")
                {
                    Editable = Rec."Aging Type" = Rec."Aging Type"::Season;
                    ToolTip = 'Specifies the Reference Season.';
                }
                field(InitialDepreciation; Rec."Initial Depreciation")
                {
                    Importance = Additional;
                    ToolTip = 'Initializing the inventory valuation for old items, outside of the inventory valuation levels.';
                }
                field(CreationDate; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field(CreatedBy; Rec."Created by")
                {
                    ToolTip = 'Specifies the Created by.';
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field(LocationGroupCode; Rec."Location Group Code")
                {
                    ToolTip = 'Specifies the Location Group Code.';
                }
                field(LocationFilter; Rec."Location Filter")
                {
                    ToolTip = 'Specifies the Location Filter.';
                }
                field(ItemNoFilter; Rec."Item No. Filter")
                {
                    ToolTip = 'Specifies the Item No. Filter.';
                }
                field(InventoryPostingGroupFilter; Rec."Inventory Posting Group Filter")
                {
                    ToolTip = 'Specifies the Inventory Posting Group Filter.';
                }
            }
            part(Control5079228; "BET FN Inventory Val. Sub")
            {
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }
            group(Revaluation)
            {
                Caption = 'Revaluation';
                group(Control5079252)
                {
                    field(PostingDateRevaluation; Rec."Posting Date Revaluation")
                    {
                        ToolTip = 'Specifies the Posting Date Revaluation.';
                    }
                    field(PostedByDate; Rec."Posted by Date")
                    {
                        Editable = false;
                        ToolTip = 'Specifies the Posted by Date.';
                    }
                    field(GenBusPostingGroup; Rec."Gen. Bus. Posting Group")
                    {
                        ToolTip = 'Specifies the Gen. Bus. Posting Group.';
                    }
                    field(JournalTemplateName; Rec."Journal Template Name")
                    {
                        Editable = false;
                        ToolTip = 'Specifies the Journal Template Name.';
                    }
                    field(JournalBatchName; Rec."Journal Batch Name")
                    {
                        Editable = false;
                        ToolTip = 'Specifies the Journal Batch Name.';
                    }
                    field(JournalCreated; Rec."Journal Created")
                    {
                        Editable = false;
                        ToolTip = 'Specifies the Journal Created.';
                    }
                    field(RevaluationPosted; Rec."Revaluation Posted")
                    {
                        Editable = false;
                        ToolTip = 'Specifies the Revaluation Posted.';
                    }
                }
                group(Journal)
                {
                    Caption = 'Journal';
                    field(InventoryValueCalculated; Rec."Inventory Value (Calculated)")
                    {
                        ToolTip = 'Specifies the Inventory Value (Calculated).';
                    }
                    field(InventoryValueRevalued; Rec."Inventory Value (Revalued)")
                    {
                        ToolTip = 'Specifies the Inventory Value (Revalued).';
                    }
                }
                group(Entries)
                {
                    Caption = 'Entries';
                    field(TotalRevaluationQuantity; Rec."Total Revaluation Quantity")
                    {
                        ToolTip = 'Specifies the Total Revaluation Quantity.';
                    }
                    field(TotalRevaluationAmount; Rec."Total Revaluation Amount")
                    {
                        ToolTip = 'Specifies the Total Revaluation Amount.';
                    }
                    field(TotalNewCostAmount; Rec."Total New Cost Amount")
                    {
                        ToolTip = 'Specifies the Total New Cost Amount.';
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079227; "BET FN Inventory Val. Stat.")
            {
                SubPageLink = "No." = field("No.");
            }
            systempart(Control5079225; Notes)
            {
            }
            systempart(Control5079226; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Inventory Valuation")
            {
                Caption = 'Inventory Valuation';
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    ToolTip = 'Statistics';

                    trigger OnAction()
                    var
                        InventoryValBuffer_LP: Page "BET FN Inventory Val. Buffer";
                    begin
                        Clear(InventoryValBuffer_LP);
                        InventoryValBuffer_LP.SetSourceDoc(Rec);
                        InventoryValBuffer_LP.Run();
                    end;
                }
                action(CalculateInventoryValue)
                {
                    Caption = 'Calculate Inventory Value';
                    Image = CalculateInventory;
                    ToolTip = 'Calculate Inventory Value';

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        Rec.TestField("Journal Created", false);

                        if not ConfirmManagement.GetResponse(CalcLinesToRevaluate_Qst, false) then
                            exit;

                        BETFNInventoryValMgt_GC.CreateLinesFromQuery(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action(CalculateDepreciation)
                {
                    Caption = 'Calculate Depreciation %';
                    Image = Discount;
                    ToolTip = 'Calculate Depreciation %';

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        Rec.TestField("Journal Created", false);

                        if not ConfirmManagement.GetResponse(CalcDepreciation_Qst, false) then
                            exit;

                        BETFNInventoryValMgt_GC.CalculateReduction(Rec);
                        CurrPage.Update(false);
                    end;
                }
            }
            group(Release)
            {
                Caption = 'Release';
                action(Reopen)
                {
                    Caption = 'Reopen';
                    Image = ReOpen;
                    ToolTip = 'Reopen';

                    trigger OnAction()
                    begin
                        BETFNInventoryValMgt_GC.SetStatus(Rec, Rec.Status::Open);
                    end;
                }
                action(Release2)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    ToolTip = 'Release';

                    trigger OnAction()
                    begin
                        BETFNInventoryValMgt_GC.SetStatus(Rec, Rec.Status::Released);
                    end;
                }
            }
            group(Posting)
            {
                Caption = 'Posting';
                action(CreateJournal)
                {
                    Caption = 'Create Journal';
                    Image = Journal;
                    ToolTip = 'Create Journal';

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        Rec.TestField("Journal Created", false);

                        if not ConfirmManagement.GetResponse(StrSubstNo(CreateRevaluationJnl_Qst, Rec."No."), false) then
                            exit;

                        BETFNInventoryValMgt_GC.CreateJournal(Rec);
                    end;
                }
                action(OpenJournal)
                {
                    Caption = 'Open Journal';
                    Image = OpenJournal;
                    ToolTip = 'Open Journal';

                    trigger OnAction()
                    var
                        ItemJournalBatch_LT: Record "Item Journal Batch";
                        ItemJnlMgt_LC: Codeunit ItemJnlManagement;
                        RevaluationsNeedsPosting_Msg: Label 'Please note, that the revaluation needs to be posted from the inventory valuation document.';
                    begin
                        Rec.TestField("Journal Created", true);

                        Message(RevaluationsNeedsPosting_Msg);

                        ItemJournalBatch_LT.Reset();
                        ItemJournalBatch_LT.SetRange("Journal Template Name", Rec."Journal Template Name");
                        ItemJournalBatch_LT.SetRange(Name, Rec."Journal Batch Name");
                        if ItemJournalBatch_LT.FindFirst() then
                            ItemJnlMgt_LC.TemplateSelectionFromBatch(ItemJournalBatch_LT);
                    end;
                }
                action(Post)
                {
                    Caption = 'Post';
                    Image = PostDocument;
                    ShortcutKey = 'F11';
                    ToolTip = 'Post';

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        if not ConfirmManagement.GetResponse(PostRevaluation_Qst, false) then
                            exit;

                        BETFNInventoryValMgt_GC.PostJournal(Rec);
                    end;
                }
                action(Navigate)
                {
                    Caption = 'Navigate';
                    Image = Navigate;
                    ToolTip = 'Navigate';

                    trigger OnAction()
                    begin
                        BETFNInventoryValMgt_GC.Navigate(Rec);
                    end;
                }
            }
        }
        area(Reporting)
        {
            action(Print)
            {
                Caption = 'Print';
                Image = "Report";
                ToolTip = 'Print';

                trigger OnAction()
                var
                    InventoryValHeader_LT: Record "BET FN Inventory Val. Header";
                    BETFNInventoryValuation_LR: Report "BET FN Inventory Valuation";
                begin
                    InventoryValHeader_LT.Reset();
                    InventoryValHeader_LT.Get(Rec."No.");
                    InventoryValHeader_LT.SetRecFilter();

                    Clear(BETFNInventoryValuation_LR);
                    BETFNInventoryValuation_LR.SetTableView(InventoryValHeader_LT);
                    BETFNInventoryValuation_LR.Run();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref(CalculateInventoryValue_Promoted; CalculateInventoryValue)
                {
                }
                actionref(CalculateDepreciation_Promoted; CalculateDepreciation)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Release', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(Reopen_Promoted; Reopen)
                {
                }
                actionref(Release2_Promoted; Release2)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Posting', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref(CreateJournal_Promoted; CreateJournal)
                {
                }
                actionref(OpenJournal_Promoted; OpenJournal)
                {
                }
                actionref(Post_Promoted; Post)
                {
                }
            }
            group(Category_Category6)
            {
                Caption = 'Print', Comment = 'Generated from the PromotedActionCategories property index 5.';

                actionref(Print_Promoted; Print)
                {
                }
            }
            group(Category_Category7)
            {
                Caption = 'Navigate', Comment = 'Generated from the PromotedActionCategories property index 6.';

                actionref(Navigate_Promoted; Navigate)
                {
                }
            }
        }
    }

    var
        BETFNInventoryValMgt_GC: Codeunit "BET FN Inventory Val. Mgt.";
        CalcDepreciation_Qst: Label 'Do you really want to calculate the depreciation?';
        CalcLinesToRevaluate_Qst: Label 'Do you really want to calculate the lines to valuate?';
        CreateRevaluationJnl_Qst: Label 'Do you really want to create the revalation journal for %1?', Comment = '%1 = "BET FN Inventory Val. Header"."No."';
        PostRevaluation_Qst: Label 'Do you really want to post the revaluation?';
}

