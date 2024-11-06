/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232707 "BET FN Control Lines EDI"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    ApplicationArea = All;
    Caption = 'Control Lines EDI';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                    ToolTip = 'Specifies the Company.';
                }
                field("IN PRICAT Without Error"; Rec."IN PRICAT Without Error")
                {
                    ToolTip = 'Specifies the number of incoming PRICAT-documents without error.';
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN PRICAT Error"; Rec."IN PRICAT Error")
                {
                    ToolTip = 'Specifies the number of incoming PRICAT -documents with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("IN ORDRSP Without Error"; Rec."IN ORDRSP Without Error")
                {
                    ToolTip = 'Specifies the number of incoming ORDRSP-documents without error.';
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN ORDRSP Error"; Rec."IN ORDRSP Error")
                {
                    ToolTip = 'Specifies the number of incoming ORDRSP -documents with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("IN ORDERS Error"; Rec."IN ORDERS Error")
                {
                    ToolTip = 'Specifies the value of the IN ORDERS Error field.', Comment = '%';
                }
                field("IN ORDERS Without Error"; Rec."IN ORDERS Without Error")
                {
                    ToolTip = 'Specifies the value of the IN ORDERS Without Error field.', Comment = '%';
                }

                field("IN DESADV Without Error"; Rec."IN DESADV Without Error")
                {
                    ToolTip = 'Specifies the number of incoming DESADV-documents without error.';
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN DESADV Error"; Rec."IN DESADV Error")
                {
                    ToolTip = 'Specifies the number of incoming DESADV-documents with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("IN SLSRPT Without Error"; Rec."IN SLSRPT Without Error")
                {
                    ToolTip = 'Specifies the number of incoming SLSRPT-documents with error.';
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN SLSRPT Error"; Rec."IN SLSRPT Error")
                {
                    ToolTip = 'Specifies the number of incoming SLSRPT-documents with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("IN INVRPT Without Error"; Rec."IN INVRPT Without Error")
                {
                    ToolTip = 'Specifies the number of incoming INVRPT-documents with error.';
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN INVRPT Error"; Rec."IN INVRPT Error")
                {
                    ToolTip = 'Specifies the number of incoming INVRPT-documents with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("IN INVOIC Without Error"; Rec."IN INVOIC Without Error")
                {
                    ToolTip = 'Specifies the number of incoming INVOIC-documents without error.';
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN INVOIC Error"; Rec."IN INVOIC Error")
                {
                    ToolTip = 'Specifies the number of incoming INVOIC-documents with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("OUT ORDERS To Create"; Rec."OUT ORDERS To Create")
                {
                    ToolTip = 'Specifies the number of outgoing ORDER-documents To Create.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowToCreate_G;
                }
                field("OUT ORDERS To Create Error"; Rec."OUT ORDERS To Create Error")
                {
                    ToolTip = 'Specifies the number of outgoing ORDER-documents To Create with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
                field("OUT ORDERS To Export"; Rec."OUT ORDERS To Export")
                {
                    ToolTip = 'Specifies the number of outgoing ORDER-documents To Export.';
                    BlankZero = true;
                    Style = Favorable;
                    StyleExpr = true;
                    Visible = ShowToExport_G;
                }
                field("OUT ORDERS To Export Error"; Rec."OUT ORDERS To Export Error")
                {
                    ToolTip = 'Specifies the number of outgoing ORDER-documents To Export with error.';
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                ToolTip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateEDIControlLines(Rec, true);
                    SetVisibilityColumns(true, true, true, true);
                end;
            }
            group(Visibility)
            {
                Caption = 'Visibility';
                action("All Columns Visible")
                {
                    Caption = 'All Columns Visible';
                    ToolTip = 'All Columns Visible';
                    Image = UpdateXML;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(true, true, true, true);
                    end;
                }
                action("All Without Error")
                {
                    Caption = 'All Without Error';
                    ToolTip = 'All Without Error';
                    Image = UpdateXML;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(true, false, true, true);
                    end;
                }
                action("All with Error")
                {
                    Caption = 'All with Error';
                    ToolTip = 'All with Error';
                    Image = UpdateXML;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(false, true, false, false);
                    end;
                }
                action("All to Create")
                {
                    Caption = 'All to Create';
                    ToolTip = 'All to Create';
                    Image = UpdateXML;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(false, false, true, false);
                    end;
                }
                action("All to Export")
                {
                    Caption = 'All to Export';
                    ToolTip = 'All to Export';
                    Image = UpdateXML;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(false, false, false, true);
                    end;
                }
            }
        }
        area(Navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                ToolTip = 'Controll Line Company Setup';
                Image = SetupLines;
                RunObject = page "BET FN Control Line Co Setup";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Visibility', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.CreateEDIControlLines(Rec, true);
        SetVisibilityColumns(true, true, true, true);
    end;

    var
        ShowError_G: Boolean;
        ShowToCreate_G: Boolean;
        ShowToExport_G: Boolean;
        ShowWithoutError_G: Boolean;

    local procedure SetVisibilityColumns(ShowWithoutError_P: Boolean; ShowError_P: Boolean; ShowToCreate_P: Boolean; ShowToExport_P: Boolean)
    begin
        ShowWithoutError_G := ShowWithoutError_P;
        ShowError_G := ShowError_P;
        ShowToCreate_G := ShowToCreate_P;
        ShowToExport_G := ShowToExport_P;
        CurrPage.Update(false);
    end;
}

