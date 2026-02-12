/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5079344 "BET FN Washing Labels"
{
    // USC 28.07.11 neue Pflegesymbole-Page

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Washing Labels';
    PageType = List;
    SourceTable = "BET FN Washing Labels";
    SourceTableView = sorting(Sequence);
    Extensible = true;
#pragma warning disable AL0432
    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;

                field("Code"; Rec.Code)
                {
                }
#pragma warning disable AW0009
#pragma warning disable LC0064
                field(Picture; Rec.Picture)
                {
                }
#pragma warning restore LC0064
#pragma warning restore AW0009
                field("Washing Type"; Rec."Washing Type")
                {
                }
                field(Description; Rec.Description)
                {
                    Visible = false;
                }
                field("Long Text"; Rec."Long Text")
                {
                }
                field("Picture Text"; Rec."Picture Text")
                {
                    Visible = false;
                }
                field(Fontsize; Rec.Fontsize)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
                field(Height; Rec.Height)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
                field(Sequence; Rec.Sequence)
                {
                    Visible = false;
                }
            }
            group(Control1117300002)
            {
                ShowCaption = false;

                field(Picture_big; Rec."Picture Media")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(InitializeWashinLabels)
            {
                ApplicationArea = All;
                Caption = 'Initialize Washing Labels';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Insert;
                ToolTip = 'Initialize Washing Labels';

                trigger OnAction()
                var
                    BETFNPictureMgt: Codeunit "BET FN Picture Mgt";
                begin
                    BETFNPictureMgt.InitializeWashingLabels();
                end;
            }
            action("Upload Washing Symbol")
            {
                ApplicationArea = All;
                Caption = 'Upload Washing Symbol';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a png/jpeg file.';
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    FileInStream: InStream;
                    SelectPictureTxt: Label 'Select a file to upload';
                    ClientFileName: Text;
                begin
                    Clear(Rec."Picture Media");
                    if not UploadIntoStream(SelectPictureTxt, '', '', ClientFileName, FileInStream) then
                        exit;

                    Rec."Picture Media".ImportStream(FileInStream, ClientFileName);
                    Rec.Modify(true);
                end;

            }
            action("Upload Washing Symbols ZIP")
            {
                ApplicationArea = All;
                Caption = 'Upload Washing Symbols zip';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a zip file containing the current washing symbols. The zip file must contain png or jpeg files with specific file names to match the washing symbol code.';
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                Visible = false;
                trigger OnAction()
                var
                    BETFNPictureMgt: Codeunit "BET FN Picture Mgt";
                begin
                    BETFNPictureMgt.ImportWashingLabelPictures();
                end;

            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.TransferFields(xRec, false);
        Rec.Description := '';
        Rec."Long Text" := '';
        Clear(Rec.Picture);
    end;

    trigger OnAfterGetCurrRecord()
    var
        BETFNPictureMgt: Codeunit "BET FN Picture Mgt";
        RecordRefRef: RecordRef;
    begin
        RecordRefRef.GetTable(Rec);
        BETFNPictureMgt.GetWashingLabelPicture(RecordRefRef);
        RecordRefRef.SetTable(Rec);
    end;

    trigger OnAfterGetRecord()
    var
        BETFNPictureMgt: Codeunit "BET FN Picture Mgt";
        RecordRefRef: RecordRef;
    begin
        RecordRefRef.GetTable(Rec);
        BETFNPictureMgt.GetWashingLabelPicture(RecordRefRef);
        RecordRefRef.SetTable(Rec);
    end;

    trigger OnOpenPage()
    begin
        Rec.CreateNotificationIfWashingSymbolsNotLicensed();
    end;
#pragma warning restore AL0432
}