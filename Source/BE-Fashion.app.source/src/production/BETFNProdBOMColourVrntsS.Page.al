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

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Colour Code"; Rec."Colour Code")
                {
                    Tooltip = 'Specifies the value of the Colour Code field.';
                    ApplicationArea = All;
                }
                field(ColourValue; Rec.Picture)
                {
                    Tooltip = 'Specifies the value of the ColourValue field.';
                    ApplicationArea = All;
                    Caption = 'Farbe';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Tooltip = 'Specifies the value of the Colour Description field.';
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Tooltip = 'Specifies the value of the Item Description field.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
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
                    ApplicationArea = All;
                    Caption = 'Sizes &Consumption';
                    Tooltip = 'Sizes &Consumption';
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
                Caption = '&Functions';
                action("&Copy quantities to a colour")
                {
                    ApplicationArea = All;
                    Caption = '&Copy quantities to a colour';
                    Tooltip = '&Copy quantities to a colour';
                    Image = CopyCostBudget;

                    trigger OnAction()
                    var
                        ProdBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                        CopyConsumptionToOtherColourQst: Label 'Would you like to copy the consumption to ONE other colour?';
                    begin
                        if not Confirm(CopyConsumptionToOtherColourQst) then
                            exit;
                        ProdBOMMgt_LC.CopyConsumptionToOtherColour(BomNo_G, Rec."Item No.", Rec."Colour Code", false);
                    end;
                }
                action("Copy quantities to &all colours")
                {
                    ApplicationArea = All;
                    Caption = 'Copy quantities to &all colours';
                    Tooltip = 'Copy quantities to &all colours';
                    Image = CopyCosttoGLBudget;

                    trigger OnAction()
                    var
                        ProdBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                        CopyConsumptionToAllOtherColoursQst: Label 'Would you like to copy the consumption to ALL other colours?';
                    begin
                        if not Confirm(CopyConsumptionToAllOtherColoursQst) then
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

