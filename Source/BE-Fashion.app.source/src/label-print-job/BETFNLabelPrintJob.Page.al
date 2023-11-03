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

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the Label Print Job according to the specific number series.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(Rec, xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                    ToolTip = 'Specifies the date when the related document was created.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                    ToolTip = 'Specifies the type of source document that the label print job relates to.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                    ToolTip = 'Specifies the number of the source document that the label print job originates from.';
                }
                field("Label Type"; Rec."Label Type")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the code of the label type used in the label print job.';
                }
                field("Label Type Description"; Rec."Label Type Description")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the description of the label type used in the label print job.';
                }
                field("Printer Name"; Rec."Printer Name")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the printer that the user will be allowed to use or on which the labels will be printed.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                    ToolTip = 'Specifies whether the document is open, has been released to the next stage of processing or has already been printed.';
                }
                field("Sales Type"; Rec."Sales Type")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the sales price type, which defines whether the price is for an individual, group, all customers, or a campaign.';
                }
                field("Sales Code"; Rec."Sales Code")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the code that belongs to the Sales Type.';
                }
                field("Sales Price Date"; Rec."Sales Price Date")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the date from which the sales price should be found.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the code for the currency of the sales price.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the location of the source document or the location or the location where the label print job is used for.';
                }
                field(ScanField_G; ScanField_G)
                {
                    ApplicationArea = All;
                    Caption = 'Scan Field';
                    ToolTip = 'Specifies the ability of a quick insert of an item, e. g. by scanning an EAN barcode.';

                    trigger OnValidate()
                    begin
                        ScanBarcode(Rec, ScanField_G);
                    end;
                }
            }
            part(Control5079218; "BET FN Label Print Job Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079216; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079217; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Get Inventory")
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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

