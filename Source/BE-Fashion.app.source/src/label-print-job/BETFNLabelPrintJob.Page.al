/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
page 5079321 "BET FN Label Print Job"
{

    Caption = 'Label Print Job';
    PageType = Card;
    SourceTable = "BET FN Label Print Job Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the Label Print Job according to the specific number series.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(Rec, xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Document Date"; Rec."Document Date")
                {
                    Editable = false;
                    Importance = Additional;
                    ToolTip = 'Specifies the date when the related document was created.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    Editable = false;
                    Importance = Additional;
                    ToolTip = 'Specifies the type of source document that the label print job relates to.';
                }
                field("Source No."; Rec."Source No.")
                {
                    Editable = false;
                    Importance = Additional;
                    ToolTip = 'Specifies the number of the source document that the label print job originates from.';
                }
                field("Label Type"; Rec."Label Type")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the code of the label type used in the label print job.';
                }
                field("Label Type Description"; Rec."Label Type Description")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the description of the label type used in the label print job.';
                }
                field("Printer Name"; Rec."Printer Name")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the printer that the user will be allowed to use or on which the labels will be printed.';
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    Importance = Promoted;
                    ToolTip = 'Specifies whether the document is open, has been released to the next stage of processing or has already been printed.';
                }
                field("Sales Type"; Rec."Sales Type")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the sales price type, which defines whether the price is for an individual, group, all customers, or a campaign.';
                }
                field("Sales Code"; Rec."Sales Code")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the code that belongs to the Sales Type.';
                }
                field("Sales Price Date"; Rec."Sales Price Date")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the date from which the sales price should be found.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the code for the currency of the sales price.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the location of the source document or the location or the location where the label print job is used for.';
                }
                field(ScanField_G; ScanField_G)
                {
                    Caption = 'Scan Field';
                    ToolTip = 'Specifies the ability of a quick insert of an item, e. g. by scanning an EAN barcode.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by field "BET ADD ScanField"';
                    ObsoleteTag = '23.5';

                    trigger OnValidate()
                    begin
                        ScanBarcode(Rec, ScanField_G);
                    end;
                }
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    var
                        BarcodeScanCapLbl: Label 'Scan';
                    begin
                        CurrPage.BETFNScanField.Caption(BarcodeScanCapLbl);
                        CurrPage.BETFNScanField.Focus();
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        Barcode: Text;
                    begin
                        if Value = '' then
                            exit;

                        Rec.Modify(true);
                        Barcode := CopyStr(Value, 1, 20);
                        ScanBarcode(Rec, Barcode);
                        CurrPage.Update(false);
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
            }
            part(Control5079218; "BET FN Label Print Job Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079216; Notes)
            {
            }
            systempart(Control5079217; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Get Inventory")
            {
                Caption = 'Get Inventory';
                Ellipsis = true;
                Image = GetBinContent;
                ToolTip = 'Use a function to create label print job lines with items based on the actual inventory in the specified location.';

                trigger OnAction()
                begin
                    CreatePrintJobLinesFromInventory(Rec);
                end;
            }
            action(Freigeben)
            {
                Caption = 'Freigeben';
                Image = ReleaseDoc;
                ToolTip = 'Release the document to the next stage of processing. The recorded data will be checked. You must reopen the document before you can make changes to it.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22614 Pending removal - action will be replaced by new action Release';
                ObsoleteTag = '21.3';

                trigger OnAction()
                begin
                    ReleaseDoc(Rec);
                end;
            }
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                ToolTip = 'Release the document to the next stage of processing. The recorded data will be checked. You must reopen the document before you can make changes to it.';

                trigger OnAction()
                begin
                    ReleaseDoc(Rec);
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                Image = ReOpen;
                ToolTip = 'Reopen the document to change it.';

                trigger OnAction()
                begin
                    ReOpenDoc(Rec);
                end;
            }
            action(Print)
            {
                Caption = 'Print';
                Image = PostPrint;
                ToolTip = 'Finishes the document and prints the labels on the selected printer.';

                trigger OnAction()
                begin
                    PrintDoc(Rec);
                end;
            }
            action(Preview)
            {
                Caption = 'Preview';
                Image = PrintReport;
                ToolTip = 'Generates a preview of the labels to print.';

                trigger OnAction()
                begin
                    PreviewDoc(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref(Freigeben_Promoted; Freigeben)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22614 Pending removal - action will be replaced by new action Release';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref(Release_Promoted; Release)
                {
                }
                actionref(Print_Promoted; Print)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(Preview_Promoted; Preview)
                {
                }
            }
        }
    }

    var
        ScanField_G: Text;

    local procedure ReleaseDoc(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt_LC.Release(LabelPrintJobHeader_PT, false);
    end;

    local procedure ReOpenDoc(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt_LC.ReOpen(LabelPrintJobHeader_PT, false);
    end;

    local procedure PrintDoc(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt_LC.PrintLabels(LabelPrintJobHeader_PT, false);
    end;

    local procedure PreviewDoc(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt_LC.Preview(LabelPrintJobHeader_PT);
    end;

    local procedure ScanBarcode(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var Barcode_P: Text)
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt_LC.ScanBarcode(LabelPrintJobHeader_PT, Barcode_P);
    end;

    local procedure CreatePrintJobLinesFromInventory(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt_LC.CreateLabelPrintJobLinesFromInventory(LabelPrintJobHeader_PT);
    end;
}

