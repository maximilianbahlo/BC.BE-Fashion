/// <summary>
/// [product-planning]
/// List page for Product Delivery Planning
/// Modules: 
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

page 5594148 "Product Delivery Planning List"
{
    AccessByPermission = tabledata "Product Delivery Planning" = R;
    ApplicationArea = All;
    Caption = 'Product Delivery Planning';
    PageType = List;
    SourceTable = "Product Delivery Planning";
    UsageCategory = Lists;
    Editable = true;
    Extensible = true;
    CardPageId = "Product Delivery Planning Card";
    PopulateAllFields = true;
    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;

                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = StatusStyle;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = ItemNoEditable;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = ColourCodeEditable;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = VendorNoEditable;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Editable = ItemCategoryEditable and ItemCategoryCodeEditable;
                }
                field("Division Code"; Rec."Division Code")
                {
                    Editable = DivisionEditable and DivisionCodeEditable;
                }
                field("Delivery Type"; Rec."Delivery Type")
                {
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Delivery Rhythm"; Rec."Delivery Rhythm")
                {
                    Editable = DeliveryRhythmEditable;
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';

                action(SetActive)
                {
                    Caption = 'Set Active';
                    Image = Approve;
                    ToolTip = 'Sets the status of selected entries to Active.';

                    trigger OnAction()
                    var
                        ProductDeliveryPlan: Record "Product Delivery Planning";
                        PDPManagement: Codeunit "Prod Deliv Planning Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ProductDeliveryPlan);
                        PDPManagement.SetStatusForMultiple(ProductDeliveryPlan, ProductDeliveryPlan.Status::Active);
                        CurrPage.Update(false);
                    end;
                }
                action(SetInactive)
                {
                    Caption = 'Set Inactive';
                    Image = Cancel;
                    ToolTip = 'Sets the status of selected entries to Inactive.';

                    trigger OnAction()
                    var
                        ProductDeliveryPlan: Record "Product Delivery Planning";
                        PDPManagement: Codeunit "Prod Deliv Planning Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ProductDeliveryPlan);
                        PDPManagement.SetStatusForMultiple(ProductDeliveryPlan, ProductDeliveryPlan.Status::Inactive);
                        CurrPage.Update(false);
                    end;
                }
            }
            action(TestSearch)
            {
                ApplicationArea = All;
                Caption = 'Manual Check';
                Image = TestReport;
                ToolTip = 'Opens the manual check page to verify search logic and delivery date calculation.';

                trigger OnAction()
                var
                    ManualCheckPage: Page "Prod Deliv Plan Manual Check";
                begin
                    ManualCheckPage.SetSearchCriteriaFromRecord(Rec);
                    ManualCheckPage.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(SetActive_Promoted; SetActive)
                {
                }
                actionref(SetInactive_Promoted; SetInactive)
                {
                }
                actionref(TestSearch_Promoted; TestSearch)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
        SetFieldEditability();
    end;

    trigger OnOpenPage()
    begin
        SetFieldVisibility();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // When opened with filter from Item context, populate Item No. with Validate
        // This ensures OnValidate trigger runs and populates Vendor/Category/Division/Colour defaults
        if Rec.GetFilter("Item No.") <> '' then
            // Extract the actual item number from filter (format: 'ITEM123|')
            if Rec.GetRangeMin("Item No.") = Rec.GetRangeMax("Item No.") then
                Rec.Validate("Item No.", Rec.GetRangeMin("Item No."));
    end;

    var
        StatusStyle: Text;
        ItemNoEditable: Boolean;
        ColourCodeEditable: Boolean;
        VendorNoEditable: Boolean;
        ItemCategoryCodeEditable: Boolean;
        DivisionCodeEditable: Boolean;
        ItemCategoryEditable: Boolean;
        DivisionEditable: Boolean;
        DeliveryRhythmEditable: Boolean;

    local procedure SetStatusStyle()
    var
        ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    begin
        case Rec.Status of
            Rec.Status::Active:
                StatusStyle := ProdDelivPlanningMgt.GetPageStyleText(PageStyle::Favorable);
            Rec.Status::Inactive:
                StatusStyle := ProdDelivPlanningMgt.GetPageStyleText(PageStyle::Unfavorable);
        end;
    end;

    local procedure SetFieldVisibility()
    var
        HasSingleFilter: Boolean;
    begin
        // Item No.
        ItemNoEditable := true;
        if Rec.GetFilter("Item No.") <> '' then begin
            HasSingleFilter := Rec.GetRangeMin("Item No.") = Rec.GetRangeMax("Item No.");
            if HasSingleFilter then
                ItemNoEditable := false;
        end;

        // Colour Code
        ColourCodeEditable := true;
        if Rec.GetFilter("Colour Code") <> '' then begin
            HasSingleFilter := Rec.GetRangeMin("Colour Code") = Rec.GetRangeMax("Colour Code");
            if HasSingleFilter then
                ColourCodeEditable := false;
        end;

        // Vendor No.
        VendorNoEditable := true;
        if Rec.GetFilter("Vendor No.") <> '' then begin
            HasSingleFilter := Rec.GetRangeMin("Vendor No.") = Rec.GetRangeMax("Vendor No.");
            if HasSingleFilter then
                VendorNoEditable := false;
        end;

        // Item Category Code
        ItemCategoryCodeEditable := true;
        if Rec.GetFilter("Item Category Code") <> '' then begin
            HasSingleFilter := Rec.GetRangeMin("Item Category Code") = Rec.GetRangeMax("Item Category Code");
            if HasSingleFilter then
                ItemCategoryCodeEditable := false;
        end;

        // Division Code
        DivisionCodeEditable := true;
        if Rec.GetFilter("Division Code") <> '' then begin
            HasSingleFilter := Rec.GetRangeMin("Division Code") = Rec.GetRangeMax("Division Code");
            if HasSingleFilter then
                DivisionCodeEditable := false;
        end;
    end;

    local procedure SetFieldEditability()
    begin
        ItemCategoryEditable := (Rec."Item No." = '');
        // Division is editable only when Item Category is empty (independent of Item No.)
        DivisionEditable := (Rec."Item Category Code" = '');
        DeliveryRhythmEditable := (Rec."Delivery Type" = Rec."Delivery Type"::Periodically);
    end;
}
