/// <summary>
/// [product-planning]
/// Manual check page for Product Delivery Planning search logic
/// Modules: 
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

page 5594152 "Prod Deliv Plan Manual Check"
{
    ApplicationArea = All;
    Caption = 'Product Delivery Planning Manual Check';
    PageType = Document;
    SourceTable = "Product Delivery Planning";
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    DataCaptionExpression = '';

    layout
    {
        area(Content)
        {
            group(SearchCriteria)
            {
                Caption = 'Search Criteria';

                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No. to search for.';
                    Editable = true;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code to search for.';
                    Editable = true;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No. to search for.';
                    Editable = true;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code to search for.';
                    Editable = true;
                }
                field("Division Code"; Rec."Division Code")
                {
                    ToolTip = 'Specifies the Division Code to search for.';
                    Editable = true;
                }
                field(ReferenceDate; ReferenceDate)
                {
                    Caption = 'Reference Date';
                    ToolTip = 'Specifies the reference date for periodic delivery date calculation.';
                    Editable = true;
                }
            }
            group(SearchResults)
            {
                Caption = 'Search Results';
                Editable = false;

                field(FoundEntryNo; FoundEntryNo)
                {
                    Caption = 'Found Entry No.';
                    ToolTip = 'Entry No. of the found Product Delivery Plan.';
                    StyleExpr = FoundStyleExpr;

                    trigger OnDrillDown()
                    begin
                        ShowFoundPlan();
                    end;
                }
                field(SearchLevel; SearchLevel)
                {
                    Caption = 'Search Level';
                    ToolTip = 'Search hierarchy level where the plan was found.';
                    StyleExpr = FoundStyleExpr;
                    MultiLine = true;
                }
                field(FoundDeliveryType; FoundDeliveryType)
                {
                    Caption = 'Delivery Type';
                    ToolTip = 'Delivery Type of the found plan.';
                    StyleExpr = FoundStyleExpr;
                }
                field(FoundFirstDeliveryDate; FoundFirstDeliveryDate)
                {
                    Caption = 'First Delivery Date';
                    ToolTip = 'First Delivery Date from the found plan.';
                    StyleExpr = FoundStyleExpr;
                }
                field(FoundDeliveryRhythm; FoundDeliveryRhythm)
                {
                    Caption = 'Delivery Rhythm';
                    ToolTip = 'Delivery Rhythm from the found plan.';
                    StyleExpr = FoundStyleExpr;
                }
                field(CalculatedDeliveryDate; CalculatedDeliveryDate)
                {
                    Caption = 'Calculated Delivery Date';
                    ToolTip = 'Calculated delivery date based on the found plan.';
                    StyleExpr = FoundStyleExpr;
                    Style = Strong;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Calculate)
            {
                Caption = 'Calculate';
                Image = Calculate;
                ToolTip = 'Executes the search and calculates the delivery date.';

                trigger OnAction()
                begin
                    ExecuteSearch();
                end;
            }
            action("Clear")
            {
                Caption = 'Clear';
                Image = ClearFilter;
                ToolTip = 'Clears all search criteria and results.';

                trigger OnAction()
                begin
                    ClearAll();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref(Clear_Promoted; "Clear")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.FindFirst() then begin
            Rec.Init();
            Rec.Insert();
        end;

        // Apply initial values if set via SetSearchCriteriaFromRecord
        if InitialItemNo <> '' then
            Rec."Item No." := InitialItemNo;
        if InitialColourCode <> '' then
            Rec."Colour Code" := InitialColourCode;
        if InitialVendorNo <> '' then
            Rec."Vendor No." := InitialVendorNo;
        if InitialItemCategoryCode <> '' then
            Rec."Item Category Code" := InitialItemCategoryCode;
        if InitialDivisionCode <> '' then
            Rec."Division Code" := InitialDivisionCode;

        if (InitialItemNo <> '') or (InitialColourCode <> '') or (InitialVendorNo <> '') or
           (InitialItemCategoryCode <> '') or (InitialDivisionCode <> '') then
            Rec.Modify();

        ReferenceDate := WorkDate();
        ClearResults();
    end;

    local procedure ExecuteSearch()
    var
        FoundPlan: Record "Product Delivery Planning";
        ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    begin
        ClearResults();

        // Execute search and calculate delivery date in one call
        CalculatedDeliveryDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
            '',  // CompanyName (empty = current company)
            Rec."Item No.",
            Rec."Colour Code",
            Rec."Vendor No.",
            Rec."Item Category Code",
            Rec."Division Code",
            ReferenceDate,
            FoundEntryNo,
            FoundPlan
        );

        if FoundEntryNo <> 0 then begin
            FoundDeliveryType := FoundPlan."Delivery Type";
            FoundFirstDeliveryDate := FoundPlan."First Delivery Date";
            FoundDeliveryRhythm := FoundPlan."Delivery Rhythm";
            SearchLevel := DetermineSearchLevel(FoundPlan);
            FoundStyleExpr := ProdDelivPlanningMgt.GetPageStyleText(PageStyle::Favorable);
        end else begin
            FoundDeliveryType := FoundDeliveryType::Date;
            FoundFirstDeliveryDate := 0D;
            Clear(FoundDeliveryRhythm);
            CalculatedDeliveryDate := 0D;
            SearchLevel := NoMatchingPlanFoundLbl;
            FoundStyleExpr := ProdDelivPlanningMgt.GetPageStyleText(PageStyle::Unfavorable);
        end;

        CurrPage.Update(false);
    end;

    local procedure DetermineSearchLevel(FoundPlan: Record "Product Delivery Planning"): Text
    var
        ItemFilled: Boolean;
        ColourFilled: Boolean;
        VendorFilled: Boolean;
        ItemCatFilled: Boolean;
        DivisionFilled: Boolean;
    begin
        // Determine which fields are filled in the found plan
        ItemFilled := FoundPlan."Item No." <> '';
        ColourFilled := FoundPlan."Colour Code" <> '';
        VendorFilled := FoundPlan."Vendor No." <> '';
        ItemCatFilled := FoundPlan."Item Category Code" <> '';
        DivisionFilled := FoundPlan."Division Code" <> '';

        // Map to search hierarchy levels
        if ItemFilled and ColourFilled and VendorFilled then
            exit(SearchLevel1Lbl);
        if ItemFilled and ColourFilled and not VendorFilled then
            exit(SearchLevel2Lbl);
        if ItemFilled and not ColourFilled and VendorFilled then
            exit(SearchLevel3Lbl);
        if ItemFilled and not ColourFilled and not VendorFilled then
            exit(SearchLevel4Lbl);
        if ItemCatFilled and VendorFilled then
            exit(SearchLevel5Lbl);
        if ItemCatFilled and not VendorFilled then
            exit(SearchLevel6Lbl);
        if DivisionFilled and VendorFilled then
            exit(SearchLevel7Lbl);
        if DivisionFilled and not VendorFilled then
            exit(SearchLevel8Lbl);
        if VendorFilled and not ItemFilled and not ItemCatFilled and not DivisionFilled then
            exit(SearchLevel9Lbl);
        if not ItemFilled and not ColourFilled and not VendorFilled and not ItemCatFilled and not DivisionFilled then
            exit(SearchLevel10Lbl);
        exit(SearchLevel11Lbl);
    end;

    local procedure ClearResults()
    var
        ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    begin
        FoundEntryNo := 0;
        FoundDeliveryType := FoundDeliveryType::Date;
        FoundFirstDeliveryDate := 0D;
        Clear(FoundDeliveryRhythm);
        CalculatedDeliveryDate := 0D;
        SearchLevel := '';
        FoundStyleExpr := ProdDelivPlanningMgt.GetPageStyleText(PageStyle::Standard);
    end;

    local procedure ClearAll()
    begin
        Rec."Item No." := '';
        Rec."Colour Code" := '';
        Rec."Vendor No." := '';
        Rec."Item Category Code" := '';
        Rec."Division Code" := '';
        ReferenceDate := WorkDate();
        ClearResults();
        CurrPage.Update(false);
    end;

    local procedure ShowFoundPlan()
    var
        ProductDeliveryPlan: Record "Product Delivery Planning";
    begin
        if FoundEntryNo = 0 then
            exit;

        if ProductDeliveryPlan.Get(FoundEntryNo) then
            Page.Run(Page::"Product Delivery Planning Card", ProductDeliveryPlan);
    end;

    /// <summary>
    /// Initializes search criteria from an existing Product Delivery Planning record
    /// </summary>
    /// <param name="SourceRecord">Source record to copy criteria from</param>
    procedure SetSearchCriteriaFromRecord(SourceRecord: Record "Product Delivery Planning")
    begin
        InitialItemNo := SourceRecord."Item No.";
        InitialColourCode := SourceRecord."Colour Code";
        InitialVendorNo := SourceRecord."Vendor No.";
        InitialItemCategoryCode := SourceRecord."Item Category Code";
        InitialDivisionCode := SourceRecord."Division Code";
    end;

    var
        FoundDeliveryRhythm: DateFormula;
        ReferenceDate: Date;
        FoundEntryNo: Integer;
        FoundDeliveryType: Enum "Delivery Type";
        FoundFirstDeliveryDate: Date;
        CalculatedDeliveryDate: Date;
        SearchLevel: Text;
        FoundStyleExpr: Text;
        InitialItemNo: Code[20];
        InitialColourCode: Code[35];
        InitialVendorNo: Code[20];
        InitialItemCategoryCode: Code[20];
        InitialDivisionCode: Code[10];
        NoMatchingPlanFoundLbl: Label 'No matching plan found.';
        SearchLevel1Lbl: Label 'Level 1: Item + Colour + Vendor';
        SearchLevel2Lbl: Label 'Level 2: Item + Colour';
        SearchLevel3Lbl: Label 'Level 3: Item + Vendor';
        SearchLevel4Lbl: Label 'Level 4: Item only';
        SearchLevel5Lbl: Label 'Level 5: Item Category + Vendor';
        SearchLevel6Lbl: Label 'Level 6: Item Category only';
        SearchLevel7Lbl: Label 'Level 7: Division + Vendor';
        SearchLevel8Lbl: Label 'Level 8: Division only';
        SearchLevel9Lbl: Label 'Level 9: Vendor only';
        SearchLevel10Lbl: Label 'Level 10: All empty';
        SearchLevel11Lbl: Label 'Level 11: Fallback (flexible match)';
}
