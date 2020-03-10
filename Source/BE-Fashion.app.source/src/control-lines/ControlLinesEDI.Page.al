page 5232707 "Control Lines EDI"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    Caption = 'Control Lines EDI';
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Visibility';
    SourceTable = "Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Company; Company)
                {
                }
                field("IN PRICAT Without Error"; "IN PRICAT Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN PRICAT Error"; "IN PRICAT Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("IN ORDRSP Without Error"; "IN ORDRSP Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN ORDRSP Error"; "IN ORDRSP Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("IN DESADV Without Error"; "IN DESADV Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN DESADV Error"; "IN DESADV Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("IN SLSRPT Without Error"; "IN SLSRPT Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN SLSRPT Error"; "IN SLSRPT Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("IN INVRPT Without Error"; "IN INVRPT Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN INVRPT Error"; "IN INVRPT Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("IN INVOIC Without Error"; "IN INVOIC Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                }
                field("IN INVOIC Error"; "IN INVOIC Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("OUT ORDERS To Create"; "OUT ORDERS To Create")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowToCreate_G;
                }
                field("OUT ORDERS To Create Error"; "OUT ORDERS To Create Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
                field("OUT ORDERS To Export"; "OUT ORDERS To Export")
                {
                    BlankZero = true;
                    Style = Favorable;
                    StyleExpr = TRUE;
                    Visible = ShowToExport_G;
                }
                field("OUT ORDERS To Export Error"; "OUT ORDERS To Export Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                    Visible = ShowError_G;
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CreateEDIControlLines(Rec, true);
                    SetVisibilityColumns(true, true, true, true);
                end;
            }
            group(Visibility)
            {
                Caption = 'Visibility';
                action("All Columns Visible")
                {
                    Caption = 'All Columns Visible';
                    Image = UpdateXML;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(true, true, true, true);
                    end;
                }
                action("All Without Error")
                {
                    Caption = 'All Without Error';
                    Image = UpdateXML;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(true, false, true, true);
                    end;
                }
                action("All with Error")
                {
                    Caption = 'All with Error';
                    Image = UpdateXML;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(false, true, false, false);
                    end;
                }
                action("All to Create")
                {
                    Caption = 'All to Create';
                    Image = UpdateXML;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(false, false, true, false);
                    end;
                }
                action("All to Export")
                {
                    Caption = 'All to Export';
                    Image = UpdateXML;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SetVisibilityColumns(false, false, false, true);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                Image = SetupLines;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "Control Line Company Setup";
            }
        }
    }

    trigger OnOpenPage()
    begin
        CreateEDIControlLines(Rec, true);
        SetVisibilityColumns(true, true, true, true);
    end;

    var
        ShowWithoutError_G: Boolean;
        ShowError_G: Boolean;
        ShowToCreate_G: Boolean;
        ShowToExport_G: Boolean;

    local procedure SetVisibilityColumns(ShowWithoutError_P: Boolean; ShowError_P: Boolean; ShowToCreate_P: Boolean; ShowToExport_P: Boolean)
    begin
        ShowWithoutError_G := ShowWithoutError_P;
        ShowError_G := ShowError_P;
        ShowToCreate_G := ShowToCreate_P;
        ShowToExport_G := ShowToExport_P;
        CurrPage.Update(false);
    end;
}

