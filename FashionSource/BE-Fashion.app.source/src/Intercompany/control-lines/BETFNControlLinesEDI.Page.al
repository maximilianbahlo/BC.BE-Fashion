/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232707 "BET FN Control Lines EDI"
{
    AccessByPermission = tabledata "BET FN Control Line" = R;
    ApplicationArea = All;
    Caption = 'Control Lines EDI';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                }
                field("IN PRICAT Without Error"; Rec."IN PRICAT Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        INPRICATHeader: Record "BET FN IN PRICAT Header";
                    begin
                        INPRICATHeader.Reset();
                        INPRICATHeader.SetRange("Has Error", false);
                        Clear(RecordRef);
                        RecordRef.GetTable(INPRICATHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN PRICAT Error"; Rec."IN PRICAT Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()

                    var
                        INPRICATHeader: Record "BET FN IN PRICAT Header";

                    begin
                        INPRICATHeader.Reset();
                        INPRICATHeader.SetRange("Has Error", true);
                        Clear(RecordRef);
                        RecordRef.GetTable(INPRICATHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN ORDRSP Without Error"; Rec."IN ORDRSP Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        INORDRSPHeader: Record "BET FN IN ORDRSP Header";
                    begin
                        INORDRSPHeader.Reset();
                        INORDRSPHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(INORDRSPHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN ORDRSP Error"; Rec."IN ORDRSP Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    var
                        INORDRSPHeader: Record "BET FN IN ORDRSP Header";
                    begin
                        INORDRSPHeader.Reset();
                        INORDRSPHeader.SetRange("Has Error", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(INORDRSPHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN ORDERS Error"; Rec."IN ORDERS Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    var
                        INORDERSHeader: Record "BET FN IN ORDERS Header";
                    begin
                        INORDERSHeader.Reset();
                        INORDERSHeader.SetRange("Has Error", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(INORDERSHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN ORDERS Without Error"; Rec."IN ORDERS Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        INORDERSHeader: Record "BET FN IN ORDERS Header";
                    begin
                        INORDERSHeader.Reset();
                        INORDERSHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(INORDERSHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }

                field("IN DESADV Without Error"; Rec."IN DESADV Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        INDESADVHeader: Record "BET FN IN DESADV Header";
                    begin
                        INDESADVHeader.Reset();
                        INDESADVHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(INDESADVHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN DESADV Error"; Rec."IN DESADV Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    var
                        INDESADVHeader: Record "BET FN IN DESADV Header";
                    begin
                        INDESADVHeader.Reset();
                        INDESADVHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(INDESADVHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN SLSRPT Without Error"; Rec."IN SLSRPT Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        INSLSRPTHeader: Record "BET FN IN SLSRPT Header";
                    begin
                        INSLSRPTHeader.Reset();
                        INSLSRPTHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(INSLSRPTHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN SLSRPT Error"; Rec."IN SLSRPT Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    var
                        INSLSRPTHeader: Record "BET FN IN SLSRPT Header";
                    begin
                        INSLSRPTHeader.Reset();
                        INSLSRPTHeader.SetRange("Has Error", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(INSLSRPTHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN INVRPT Without Error"; Rec."IN INVRPT Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        ININVRPTHeader: Record "BET FN IN INVRPT Header";
                    begin
                        ININVRPTHeader.Reset();
                        ININVRPTHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(ININVRPTHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN INVRPT Error"; Rec."IN INVRPT Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    var
                        ININVRPTHeader: Record "BET FN IN INVRPT Header";
                    begin
                        ININVRPTHeader.Reset();
                        ININVRPTHeader.SetRange("Has Error", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(ININVRPTHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IN INVOIC Without Error"; Rec."IN INVOIC Without Error")
                {
                    BlankZero = true;
                    Visible = ShowWithoutError_G;
                    trigger OnDrillDown()
                    var
                        ININVOICHeader: Record "BET FN IN INVOIC Header";
                    begin
                        ININVOICHeader.Reset();
                        ININVOICHeader.SetRange("Has Error", false);

                        Clear(RecordRef);
                        RecordRef.GetTable(ININVOICHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }

                field("IN INVOIC Error"; Rec."IN INVOIC Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;

                    trigger OnDrillDown()
                    var
                        ININVOICHeader: Record "BET FN IN INVOIC Header";
                    begin
                        ININVOICHeader.Reset();
                        ININVOICHeader.SetRange("Has Error", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(ININVOICHeader);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }

                field("OUT ORDERS To Create"; Rec."OUT ORDERS To Create")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowToCreate_G;
                    trigger OnDrillDown()
                    begin
                        EDIExportHandler.Reset();
                        EDIExportHandler.SetRange("Has Error", false);
                        EDIExportHandler.SetRange(Status, EDIExportHandler.Status::Create);
                        EDIExportHandler.SetRange("EDI Document Type", EDIExportHandler."EDI Document Type"::"OUT ORDERS");

                        Clear(RecordRef);
                        RecordRef.GetTable(EDIExportHandler);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;

                }
                field("OUT ORDERS To Create Error"; Rec."OUT ORDERS To Create Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    begin
                        EDIExportHandler.Reset();
                        EDIExportHandler.SetRange("Has Error", true);
                        EDIExportHandler.SetRange(Status, EDIExportHandler.Status::Create);
                        EDIExportHandler.SetRange("EDI Document Type", EDIExportHandler."EDI Document Type"::"OUT ORDERS");

                        Clear(RecordRef);
                        RecordRef.GetTable(EDIExportHandler);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("OUT ORDERS To Export"; Rec."OUT ORDERS To Export")
                {
                    BlankZero = true;
                    Style = Favorable;
                    StyleExpr = true;
                    Visible = ShowToExport_G;
                    trigger OnDrillDown()
                    begin
                        EDIExportHandler.Reset();
                        EDIExportHandler.SetRange("Has Error", false);
                        EDIExportHandler.SetRange(Status, EDIExportHandler.Status::Export);
                        EDIExportHandler.SetRange("EDI Document Type", EDIExportHandler."EDI Document Type"::"OUT ORDERS");

                        Clear(RecordRef);
                        RecordRef.GetTable(EDIExportHandler);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("OUT ORDERS To Export Error"; Rec."OUT ORDERS To Export Error")
                {
                    BlankZero = true;
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = ShowError_G;
                    trigger OnDrillDown()
                    begin
                        EDIExportHandler.Reset();
                        EDIExportHandler.SetRange("Has Error", false);
                        EDIExportHandler.SetRange(Status, EDIExportHandler.Status::Export);
                        EDIExportHandler.SetRange("EDI Document Type", EDIExportHandler."EDI Document Type"::"OUT ORDERS");

                        Clear(RecordRef);
                        RecordRef.GetTable(EDIExportHandler);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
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
        EDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
        RecordRef: RecordRef;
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

