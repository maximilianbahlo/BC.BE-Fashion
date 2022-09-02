/// <summary>
/// [production]
/// Modules: 
/// </summary>
page 5079284 "BET FN Prod BOM Colour Vrnts"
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
                field("No."; Rec."No.")
                {
                    Tooltip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No."; Rec."BET FN Model No")
                {
                    Tooltip = 'Specifies the value of the Model No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No. 2"; Rec."BET FN Model No 2")
                {
                    Tooltip = 'Specifies the value of the Model No. 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Tooltip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(SubPage; "BET FN Prod BOM Colour VrntsS")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("BET FN Model No");
            }
        }
        area(factboxes)
        {
            part(Control50000; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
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
                    RunObject = Page "BET FN Prod BOM Variant";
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
                        ProdBOMColMatrix_LP: Page "BET FN Prod BOM Colour Matrix";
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
                        ProdBOMMatrixSize_LP: Page "BET FN Prod BOM Size Matrix";
                    begin
                        ProdBOMMatrixSize_LP.SetHeaderInfos(Rec."No.", Rec."BET FN Model No", '');
                        ProdBOMMatrixSize_LP.RunModal();
                    end;
                }
                action("&Größenverbrauch")
                {
                    ApplicationArea = All;
                    Caption = 'Sizes Consumption';
                    Tooltip = 'Sizes Consumption';
                    Image = ConsumptionJournal;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ProdBOMMatrixConsumption_LP: Page "BET FN Prod BOM Consump Mtx";
                        BETFNColoursAssigned: Record "BET FN Colours Assigned";
                    begin
                        if Rec."No." = '' then
                            exit;
                        CurrPage.SubPage.Page.GetRecord(BETFNColoursAssigned);
                        ProdBOMMatrixConsumption_LP.SetHeaderInfos(Rec."No.", BETFNColoursAssigned."Item No.", BETFNColoursAssigned."Colour Code");
                        ProdBOMMatrixConsumption_LP.RunModal();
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
                        ProductionBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                        CreateProdBomVariantQst: Label 'Create Production BOM Variant for Prod. BOM %1?', Comment = '%1';
                    begin
                        if not Confirm(StrSubstNo(CreateProdBomVariantQst, Rec."No.")) then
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
        CurrPage.SubPage.Page.SetBomNo(Rec."No.");
    end;
}

