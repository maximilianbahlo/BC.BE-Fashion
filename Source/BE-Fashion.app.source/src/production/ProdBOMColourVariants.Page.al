/// <summary>
/// [production]
/// Modules: 
/// </summary>
page 5079284 "Prod. BOM Colour Variants"
{
    ApplicationArea = All;
    Caption = 'Prod.BOM Colour Variants';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Production BOM Header";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Tooltip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No."; "Model No.")
                {
                    Tooltip = 'Specifies the value of the Model No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No. 2"; "Model No. 2")
                {
                    Tooltip = 'Specifies the value of the Model No. 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Description)
                {
                    Tooltip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(SubPage; "Prod. BOM Colour Variants Sub.")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Model No.");
            }
        }
        area(factboxes)
        {
            part(Control50000; "Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
                SubPageView = SORTING("No.");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Model &BOM")
            {
                Caption = 'Model &BOM';
                action("Prod. &BOM (Details)")
                {
                    ApplicationArea = All;
                    Caption = 'Prod. &BOM (Details)';
                    Tooltip = 'Prod. &BOM (Details)';
                    Image = BOM;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Prod. BOM Variant";
                    RunPageLink = "No." = FIELD("No.");
                }
                separator(Action1117300013)
                {
                }
                action("&Colour Matrix")
                {
                    ApplicationArea = All;
                    Caption = '&Colour Matrix';
                    Tooltip = '&Colour Matrix';
                    Image = AnalysisViewDimension;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ProdBOMColMatrix_LP: Page "Prod. BOM Colour Matrix";
                    begin
                        ProdBOMColMatrix_LP.SetProdBom(Rec);
                        ProdBOMColMatrix_LP.RunModal();
                    end;
                }
                action("Size &matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Size &matrix';
                    Tooltip = 'Size &matrix';
                    Image = AnalysisView;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ProdBOMMatrixSize_LP: Page "Prod. BOM Size Matrix";
                    begin
                        ProdBOMMatrixSize_LP.SetHeaderInfos("No.", "Model No.", '');
                        ProdBOMMatrixSize_LP.RunModal();
                    end;
                }
            }
        }
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("&BOM Model Variants create")
                {
                    ApplicationArea = All;
                    Caption = '&BOM Model Variants create';
                    Tooltip = '&BOM Model Variants create';
                    Image = BulletList;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ProductionBOMMgt_LC: Codeunit "Production BOM Mgt.";
                        CreateProdBomVariantQst: Label 'Create Production BOM Variant for Prod. BOM %1?', Comment = '%1';
                    begin
                        if not Confirm(StrSubstNo(CreateProdBomVariantQst, "No.")) then
                            exit;
                        Clear(ProductionBOMMgt_LC);
                        ProductionBOMMgt_LC.CreateProdBOMVariant(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.SubPage.Page.SetBomNo("No.");
    end;
}

