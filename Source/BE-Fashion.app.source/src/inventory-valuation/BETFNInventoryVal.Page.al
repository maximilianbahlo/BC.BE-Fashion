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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                }
                field(AgingType; Rec."Aging Type")
                {
                    Importance = Promoted;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Aging Type.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ReferenceDate; Rec."Reference Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reference Date.';
                }
                field(ReferenceSeason; Rec."Reference Season")
                {
                    Editable = Rec."Aging Type" = Rec."Aging Type"::Season;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reference Season.';
                }
                field(InitialDepreciation; Rec."Initial Depreciation")
                {
                    Importance = Additional;
                    ToolTip = 'Initializing the inventory valuation for old items, outside of the inventory valuation levels.';
                    ApplicationArea = All;
                }
                field(CreationDate; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Creation Date.';
                }
                field(CreatedBy; Rec."Created by")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by.';
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field(LocationGroupCode; Rec."Location Group Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group Code.';
                }
                field(LocationFilter; Rec."Location Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Filter.';
                }
                field(ItemNoFilter; Rec."Item No. Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. Filter.';
                }
                field(InventoryPostingGroupFilter; Rec."Inventory Posting Group Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory Posting Group Filter.';
                }
            }
            part(Control5079228; "BET FN Inventory Val. Sub")
            {
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
                ApplicationArea = All;
            }
            group(Revaluation)
            {
                Caption = 'Revaluation';
                group(Control5079252)
                {
                    field(PostingDateRevaluation; Rec."Posting Date Revaluation")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Posting Date Revaluation.';
                    }
                    field(PostedByDate; Rec."Posted by Date")
                    {
                        Editable = false;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Posted by Date.';
                    }
                    field(GenBusPostingGroup; Rec."Gen. Bus. Posting Group")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Gen. Bus. Posting Group.';
                    }
                    field(JournalTemplateName; Rec."Journal Template Name")
                    {
                        Editable = false;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Journal Template Name.';
                    }
                    field(JournalBatchName; Rec."Journal Batch Name")
                    {
                        Editable = false;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Journal Batch Name.';
                    }
                    field(JournalCreated; Rec."Journal Created")
                    {
                        Editable = false;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Journal Created.';
                    }
                    field(RevaluationPosted; Rec."Revaluation Posted")
                    {
                        Editable = false;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Revaluation Posted.';
                    }
                }
                group(Journal)
                {
                    Caption = 'Journal';
                    field(InventoryValueCalculated; Rec."Inventory Value (Calculated)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Inventory Value (Calculated).';
                    }
                    field(InventoryValueRevalued; Rec."Inventory Value (Revalued)")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Inventory Value (Revalued).';
                    }
                }
                group(Entries)
                {
                    Caption = 'Entries';
                    field(TotalRevaluationQuantity; Rec."Total Revaluation Quantity")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Total Revaluation Quantity.';
                    }
                    field(TotalRevaluationAmount; Rec."Total Revaluation Amount")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Total Revaluation Amount.';
                    }
                    field(TotalNewCostAmount; Rec."Total New Cost Amount")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Total New Cost Amount.';
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control5079227; "BET FN Inventory Val. Stat.")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = All;
            }
            systempart(Control5079225; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079226; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Inventory Valuation")
            {
                Caption = 'Inventory Valuation';
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    ToolTip = 'Calculate Inventory Value';

                    trigger OnAction()
                    begin
                        Rec.TestField("Journal Created", false);

                        if not Confirm(CalcLinesToRevaluate_Qst, false) then
                            exit;

                        BETFNInventoryValMgt_GC.CreateLinesFromQuery(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action(CalculateDepreciation)
                {
                    Caption = 'Calculate Depreciation %';
                    Image = Discount;
                    ApplicationArea = All;
                    ToolTip = 'Calculate Depreciation %';

                    trigger OnAction()
                    begin
                        Rec.TestField("Journal Created", false);

                        if not Confirm(CalcDepreciation_Qst, false) then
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
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    ToolTip = 'Release';

                    trigger OnAction()
                    begin
                        BETFNInventoryValMgt_GC.SetStatus(Rec, Rec.Status::Released);
                        CurrPage.Update();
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
                    ApplicationArea = All;
                    ToolTip = 'Create Journal';

                    trigger OnAction()
                    begin
                        Rec.TestField("Journal Created", false);

                        if not Confirm(CreateRevaluationJnl_Qst, false, Rec."No.") then
                            exit;

                        BETFNInventoryValMgt_GC.CreateJournal(Rec);
                        CurrPage.Update();
                    end;
                }
                action(OpenJournal)
                {
                    Caption = 'Open Journal';
                    Image = OpenJournal;
                    ApplicationArea = All;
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
                    Caption = 'P&ost';
                    Image = PostDocument;
                    ShortCutKey = 'F11';
                    ApplicationArea = All;
                    ToolTip = 'P&ost';

                    trigger OnAction()
                    begin
                        if not Confirm(PostRevaluation_Qst, false) then
                            exit;

                        BETFNInventoryValMgt_GC.PostJournal(Rec);
                        CurrPage.Update();
                    end;
                }
                action(Navigate)
                {
                    Caption = '&Navigate';
                    Image = Navigate;
                    ApplicationArea = All;
                    ToolTip = '&Navigate';

                    trigger OnAction()
                    begin
                        BETFNInventoryValMgt_GC.Navigate(Rec);
                    end;
                }
            }
        }
        area(reporting)
        {
            action(Print)
            {
                Caption = '&Print';
                Image = "Report";
                ApplicationArea = All;
                ToolTip = '&Print';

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
        CreateRevaluationJnl_Qst: Label 'Do you really want to create the revalation journal for %1?', Comment = '%1 = "BET FN Inventory Val. Header"."No."';
        PostRevaluation_Qst: Label 'Do you really want to post the revaluation?';
        CalcLinesToRevaluate_Qst: Label 'Do you really want to calculate the lines to valuate?';
        CalcDepreciation_Qst: Label 'Do you really want to calculate the depreciation?';
}

