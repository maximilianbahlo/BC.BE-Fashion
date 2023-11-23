/// <summary>
/// [production]
/// Modules: 
/// </summary>
page 5079324 "BET FN Prod BOM Colour VrntsS"
{
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SourceTable = "BET FN Colours Assigned";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field(ColourValue; Rec.Picture)
                {
                    ToolTip = 'Specifies the value of the ColourValue field.';
                    Caption = 'Farbe';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the value of the Colour Description field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action_Lines)
            {
                Caption = 'Line';
                Image = Line;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#13653 Pending removal - group will be removed in future updates';
                action("&Größenverbrauch")
                {
                    Caption = 'Sizes Consumption';
                    ToolTip = 'Sizes Consumption';
                    Image = ConsumptionJournal;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#13653 Pending removal - action will be replaced by new page action "Sizes Consumption" in page 5079284 "BET FN Prod BOM Colour Vrnts"';

                    trigger OnAction()
                    var
                        ProdBOMMatrixConsumption_LP: Page "BET FN Prod BOM Consump Mtx";
                    begin
                        if BomNo_G = '' then
                            exit;
                        ProdBOMMatrixConsumption_LP.SetHeaderInfos(BomNo_G, Rec."Item No.", Rec."Colour Code");
                        ProdBOMMatrixConsumption_LP.RunModal();
                    end;
                }
            }
            group(Action_Functions)
            {
                Caption = 'Functions';
                action("&Copy quantities to a colour")
                {
                    Caption = 'Copy quantities to a colour';
                    ToolTip = 'Copy quantities to a colour';
                    Image = CopyCostBudget;

                    trigger OnAction()
                    var
                        ProdBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CopyConsumptionToOtherColourQst: Label 'Would you like to copy the consumption to ONE other colour?';
                    begin
                        if not ConfirmManagement.GetResponse(CopyConsumptionToOtherColourQst, false) then
                            exit;
                        ProdBOMMgt_LC.CopyConsumptionToOtherColour(BomNo_G, Rec."Item No.", Rec."Colour Code", false);
                    end;
                }
                action("Copy quantities to &all colours")
                {
                    Caption = 'Copy quantities to all colours';
                    ToolTip = 'Copy quantities to all colours';
                    Image = CopyCosttoGLBudget;

                    trigger OnAction()
                    var
                        ProdBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CopyConsumptionToAllOtherColoursQst: Label 'Would you like to copy the consumption to ALL other colours?';
                    begin
                        if not ConfirmManagement.GetResponse(CopyConsumptionToAllOtherColoursQst, false) then
                            exit;

                        ProdBOMMgt_LC.CopyConsumptionToOtherColour(BomNo_G, Rec."Item No.", Rec."Colour Code", true);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        I39OnFormat();
    end;

    var
        BomNo_G: Code[10];

    local procedure I39OnFormat()
    begin
        if Rec."RGB Value" <> 0 then;
    end;

    procedure SetBomNo(BomNo_P: Code[10])
    begin
        BomNo_G := BomNo_P;
    end;
}

