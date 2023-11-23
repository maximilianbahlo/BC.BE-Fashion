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
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No."; Rec."BET FN Model No")
                {
                    ToolTip = 'Specifies the value of the Model No. field.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Model No. 2"; Rec."BET FN Model No 2")
                {
                    ToolTip = 'Specifies the value of the Model No. 2 field.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    Editable = false;
                }
            }
            part(SubPage; "BET FN Prod BOM Colour VrntsS")
            {
                SubPageLink = "Item No." = field("BET FN Model No");
            }
        }
        area(FactBoxes)
        {
            part(Control50000; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("BET FN Model No");
                SubPageView = sorting("No.");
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
        area(Navigation)
        {
            group("Model &BOM")
            {
                Caption = 'Model BOM';
                action("Prod. &BOM (Details)")
                {
                    Caption = 'Prod. BOM (Details)';
                    ToolTip = 'Prod. BOM (Details)';
                    Image = BOM;
                    RunObject = page "BET FN Prod BOM Variant";
                    RunPageLink = "No." = field("No.");
                }
                separator(Action1117300013)
                {
                }
                action("&Colour Matrix")
                {
                    Caption = 'Colour Matrix';
                    ToolTip = 'Colour Matrix';
                    Image = AnalysisViewDimension;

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
                    Caption = 'Size matrix';
                    ToolTip = 'Size matrix';
                    Image = AnalysisView;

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
                    Caption = 'Sizes Consumption';
                    ToolTip = 'Sizes Consumption';
                    Image = ConsumptionJournal;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22621 Pending removal - action will be replaced by new action Sizes Consumption';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    var
                        BETFNColoursAssigned: Record "BET FN Colours Assigned";
                        ProdBOMMatrixConsumption_LP: Page "BET FN Prod BOM Consump Mtx";
                    begin
                        if Rec."No." = '' then
                            exit;
                        CurrPage.SubPage.Page.GetRecord(BETFNColoursAssigned);
                        ProdBOMMatrixConsumption_LP.SetHeaderInfos(Rec."No.", BETFNColoursAssigned."Item No.", BETFNColoursAssigned."Colour Code");
                        ProdBOMMatrixConsumption_LP.RunModal();
                    end;
                }
                action("Sizes Consumption")
                {
                    Caption = 'Sizes Consumption';
                    ToolTip = 'Sizes Consumption';
                    Image = ConsumptionJournal;

                    trigger OnAction()
                    var
                        BETFNColoursAssigned: Record "BET FN Colours Assigned";
                        ProdBOMMatrixConsumption_LP: Page "BET FN Prod BOM Consump Mtx";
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
        area(Processing)
        {
            group("&Functions")
            {
                Caption = 'Functions';
                action("&BOM Model Variants create")
                {
                    Caption = 'BOM Model Variants create';
                    ToolTip = 'BOM Model Variants create';
                    Image = BulletList;

                    trigger OnAction()
                    var
                        ProductionBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateProdBomVariantQst: Label 'Create Production BOM Variant for Prod. BOM %1?', Comment = '%1';
                    begin
                        if not ConfirmManagement.GetResponse(StrSubstNo(CreateProdBomVariantQst, Rec."No."), false) then
                            exit;
                        Clear(ProductionBOMMgt_LC);
                        ProductionBOMMgt_LC.CreateProdBOMVariant(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&BOM Model Variants create_Promoted"; "&BOM Model Variants create")
                {
                }
                actionref("Prod. &BOM (Details)_Promoted"; "Prod. &BOM (Details)")
                {
                }
                actionref("&Colour Matrix_Promoted"; "&Colour Matrix")
                {
                }
                actionref("Size &matrix_Promoted"; "Size &matrix")
                {
                }
#pragma warning disable AL0432
                actionref("&Größenverbrauch_Promoted"; "&Größenverbrauch")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22621 Pending removal - action will be replaced by new action Sizes Consumption';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Sizes Consumption_Promoted"; "Sizes Consumption")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.SubPage.Page.SetBomNo(Rec."No.");
    end;
}

