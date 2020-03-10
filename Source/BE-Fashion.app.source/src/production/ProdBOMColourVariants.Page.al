page 5079284 "Prod. BOM Colour Variants"
{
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
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No."; "Model No.")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No. 2"; "Model No. 2")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
            }
            part(SubPage; "Prod. BOM Colour Variants Sub.")
            {
                SubPageLink = "Item No." = FIELD("Model No.");
            }
        }
        area(factboxes)
        {
            part(Control50000; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Model No.");
                SubPageView = SORTING("No.");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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
                    Caption = 'Prod. &BOM (Details)';
                    Image = BOM;
                    Promoted = true;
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
                    Caption = '&Colour Matrix';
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
                    Caption = 'Size &matrix';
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
                    Caption = '&BOM Model Variants create';
                    Image = BulletList;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ProductionBOMMgt_LC: Codeunit "Production BOM Mgt.";
                        CreateProdBomVariantQst: Label 'Create Production BOM Variant for Prod. BOM %1?';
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

