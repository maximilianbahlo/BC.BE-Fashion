/// <summary>
/// [product-planning]
/// Card page for Product Delivery Planning
/// Modules: 
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

page 5594149 "Product Delivery Planning Card"
{
    Caption = 'Product Delivery Planning';
    PageType = Card;
    SourceTable = "Product Delivery Planning";
    Extensible = true;
    ApplicationArea = All;
    UsageCategory = None;
    DataCaptionExpression = '';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    Editable = PageEditable;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    StyleExpr = StatusStyle;
                }
            }
            group(Filters)
            {
                Caption = 'Filter Criteria';

                field("Item No."; Rec."Item No.")
                {
                    Editable = PageEditable;
                    trigger OnValidate()
                    begin
                        SetFieldEditability();
                    end;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = PageEditable;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = PageEditable;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = PageEditable;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = PageEditable;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Editable = PageEditable;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Editable = PageEditable and ItemCategoryEditable;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    Editable = PageEditable;
                }
                field("Division Code"; Rec."Division Code")
                {
                    Editable = PageEditable and DivisionEditable;
                }
                field("Division Description"; Rec."Division Description")
                {
                    Editable = PageEditable;
                }
            }
            group(Delivery)
            {
                Caption = 'Delivery Information';

                field("Delivery Type"; Rec."Delivery Type")
                {
                    Editable = PageEditable;
                    trigger OnValidate()
                    begin
                        SetFieldEditability();
                    end;

                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                    Editable = PageEditable;
                }
                field("Delivery Rhythm"; Rec."Delivery Rhythm")
                {
                    Editable = PageEditable and DeliveryRhythmEditable;
                }
            }
            group(Validity)
            {
                Caption = 'Validity Period';

                field("Start Date"; Rec."Start Date")
                {
                    Editable = PageEditable;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = PageEditable;
                }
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
                    ApplicationArea = All;
                    Caption = 'Set Active';
                    Image = Approve;
                    ToolTip = 'Sets the status to Active.';

                    trigger OnAction()
                    var
                        ProductDeliveryPlan: Record "Product Delivery Planning";
                        PDPManagement: Codeunit "Prod Deliv Planning Mgt";
                    begin
                        ProductDeliveryPlan.SetRange("Entry No.", Rec."Entry No.");
                        PDPManagement.SetStatusForMultiple(ProductDeliveryPlan, ProductDeliveryPlan.Status::Active);
                        CurrPage.Update(false);
                    end;
                }
                action(SetInactive)
                {
                    ApplicationArea = All;
                    Caption = 'Set Inactive';
                    Image = Cancel;
                    ToolTip = 'Sets the status to Inactive.';

                    trigger OnAction()
                    var
                        ProductDeliveryPlan: Record "Product Delivery Planning";
                        PDPManagement: Codeunit "Prod Deliv Planning Mgt";
                    begin
                        ProductDeliveryPlan.SetRange("Entry No.", Rec."Entry No.");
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

    trigger OnAfterGetCurrRecord()
    begin
        SetFieldEditability();
        SetStatusStyle();
    end;

    var
        ItemCategoryEditable: Boolean;
        DivisionEditable: Boolean;
        DeliveryRhythmEditable: Boolean;
        PageEditable: Boolean;
        StatusStyle: Text;

    local procedure SetFieldEditability()
    begin
        ItemCategoryEditable := (Rec."Item No." = '');
        // Division is editable only when Item Category is empty (independent of Item No.)
        DivisionEditable := (Rec."Item Category Code" = '');
        DeliveryRhythmEditable := (Rec."Delivery Type" = Rec."Delivery Type"::Periodically);
        PageEditable := (Rec.Status = Rec.Status::Inactive);
    end;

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
}
