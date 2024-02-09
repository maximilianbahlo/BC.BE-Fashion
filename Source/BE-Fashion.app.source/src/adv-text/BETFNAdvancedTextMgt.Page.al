/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232638 "BET FN Advanced Text Mgt"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management';
    DataCaptionExpression = Caption();
    PageType = ListPlus;
    SourceTable = "BET FN Advanced Text Mgt Hdr";
    SourceTableView = sorting("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Language Code", "All Language Codes", "Starting Date", "Ending Date");

    layout
    {
        area(Content)
        {
            group(Control5079202)
            {
                ShowCaption = false;
                field("OptionValueCaption_G[1]"; OptionValueCaption_G[1])
                {
                    ToolTip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[1] [2];
                    Caption = 'Source No. 1';
                    Editable = false;
                    Visible = Source1Visible_G;
                }
                field("OptionValueCaption_G[2]"; OptionValueCaption_G[2])
                {
                    ToolTip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[2] [2];
                    Caption = 'Source No. 2';
                    Editable = false;
                    Visible = Source2Visible_G;
                }
                field("OptionValueCaption_G[3]"; OptionValueCaption_G[3])
                {
                    ToolTip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[3] [2];
                    Caption = 'Source No. 3';
                    Editable = false;
                    Visible = Source3Visible_G;
                }
                field("OptionValueCaption_G[4]"; OptionValueCaption_G[4])
                {
                    ToolTip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[4] [2];
                    Caption = 'Source No. 4';
                    Editable = false;
                    Visible = Source4Visible_G;
                }
            }
            repeater(General)
            {
                Caption = 'General';
                FreezeColumn = "Section Type";
                field("Language Code"; Rec."Language Code")
                {
                    ToolTip = 'Specifies the Language Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("All Language Codes"; Rec."All Language Codes")
                {
                    ToolTip = 'Specifies the All Language Codes.';
                }
                field("Text Category Code"; Rec."Text Category Code")
                {
                    ToolTip = 'Specifies the Text Category Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Text Category Description"; Rec."Text Category Description")
                {
                    ToolTip = 'Specifies the Text Category Description.';
                }
                field("Opt. Description"; Rec."Opt. Description")
                {
                    ToolTip = 'Specifies the Opt. Description.';
                }
                field("Section Type"; Rec."Section Type")
                {
                    ToolTip = 'Specifies the Section Type.';
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                    ToolTip = 'Specifies the Sales Quote.';
                    Visible = Sale_G;
                }
                field("Sales Order"; Rec."Sales Order")
                {
                    ToolTip = 'Specifies the Sales Order.';
                    Visible = Sale_G;
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                    ToolTip = 'Specifies the Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                    ToolTip = 'Specifies the Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                    ToolTip = 'Specifies the Sales Blanket Order.';
                    Visible = Sale_G;
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    ToolTip = 'Specifies the Sales Return Order.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                    ToolTip = 'Specifies the Prepmt. Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                    ToolTip = 'Specifies the Prepmt. Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                    ToolTip = 'Specifies the Purchase Quote.';
                    Visible = Purchase_G;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ToolTip = 'Specifies the Purchase Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                    ToolTip = 'Specifies the Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                    ToolTip = 'Specifies the Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                    ToolTip = 'Specifies the Purchase Blanket Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                    ToolTip = 'Specifies the Purchase Return Order.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                    ToolTip = 'Specifies the Prepmt. Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                    ToolTip = 'Specifies the Prepmt. Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
            }
            part(FashionExtendedTextLines; "BET FN Advanced Text Mgt Lns")
            {
                SubPageLink = "Advanced Text Mgt. No." = field("Entry No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(EditText)
            {
                Caption = 'Edit Text';
                ToolTip = 'Edit Text';
                Image = EditLines;
                ShortcutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    CurrPage.SaveRecord();
                    if Rec."Entry No." = 0 then begin //Page ist noch im Insert-Modus, DS noch nicht gespeichert -> erzwingen
                        Rec."Starting Date" := Today();
                        CurrPage.Update(true);
                    end;
                    Commit();
                    Rec.EditTextLines();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(EditText_Promoted; EditText)
                {
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetSource(SourceArray_G, TableNo_G);
        SetVisibility();
        Rec."All Language Codes" := true;
        Rec."Manually Text" := true;
    end;

    var
        DocumentColumnsVisible_G: Boolean;
        Purchase_G: Boolean;
        Sale_G: Boolean;
        Service_G: Boolean;
        Source1Visible_G: Boolean;
        Source2Visible_G: Boolean;
        Source3Visible_G: Boolean;
        Source4Visible_G: Boolean;
        TableNo_G: Integer;
        Caption_G: Text;
        OptionValueCaption_G: array[4] of Text;
        SourceArray_G: array[4, 3] of Text;
        TableCaption_G: Text;

    local procedure Caption(): Text
    var
    // UntitledLbl: Label 'untitled';
    begin
        Clear(Caption_G);

        if TableCaption_G <> '' then
            Caption_G := TableCaption_G + ': ';

        if Rec."Source Field 1" <> '' then
            Caption_G := Caption_G + Rec."Source Field 1 Caption" + ': ' + Rec."Source Field 1" + ', ';

        if Rec."Source Field 2" <> '' then
            Caption_G := Caption_G + Rec."Source Field 2 Caption" + ': ' + Rec."Source Field 2" + ', ';

        if Rec."Source Field 3" <> '' then
            Caption_G := Caption_G + Rec."Source Field 3 Caption" + ': ' + Rec."Source Field 3" + ', ';

        if Rec."Source Field 4" <> '' then
            Caption_G := Caption_G + Rec."Source Field 4 Caption" + ': ' + Rec."Source Field 4";

        Caption_G := DelChr(Caption_G, '>', ', ');

        exit(Caption_G);

        // exit(UntitledLbl);
    end;

    /// <summary>
    /// Edit Fashion Extended Text.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    procedure EditFashionExtendedText(RecordRef: RecordRef)
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        i: Integer;
    begin
        BETFNAdvancedTextMgt.FillAdvancedTextArray(RecordRef, SourceArray_G, OptionValueCaption_G);

        TableNo_G := RecordRef.Number();
        // Object_GT.Get(Object_GT.Type::Table, '', RecordRef.Number());
        // Object_GT.CalcFields(Caption);
        // TableCaption_G := Object_GT.Caption;
        TableCaption_G := RecordRef.Name();

        Rec.SetRange("Source Table", TableNo_G);
        for i := 1 to ArrayLen(SourceArray_G) do
            case i of
                1:
                    Rec.SetRange("Source Field 1", SourceArray_G[i] [3]);
                2:
                    Rec.SetRange("Source Field 2", SourceArray_G[i] [3]);
                3:
                    Rec.SetRange("Source Field 3", SourceArray_G[i] [3]);
                4:
                    Rec.SetRange("Source Field 4", SourceArray_G[i] [3]);
            end;

        Rec.SetSource(SourceArray_G, TableNo_G);
        SetVisibility();
    end;

    /// <summary>
    /// Set Visibility.
    /// </summary>
    procedure SetVisibility()
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(SourceArray_G) do
            case i of
                1:
                    Source1Visible_G := Rec."Source Field 1 Caption" <> '';
                2:
                    Source2Visible_G := Rec."Source Field 2 Caption" <> '';
                3:
                    Source3Visible_G := Rec."Source Field 3 Caption" <> '';
                4:
                    Source4Visible_G := Rec."Source Field 4 Caption" <> '';
            end;
    end;

    /// <summary>
    /// Set Parameters.
    /// </summary>
    /// <param name="DocumentColumnsVisible_P">Boolean.</param>
    procedure SetParameters(DocumentColumnsVisible_P: Boolean)
    begin
        DocumentColumnsVisible_G := DocumentColumnsVisible_P;
    end;

    /// <summary>
    /// Manage Columns.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    procedure ManageColumns(RecordRef: RecordRef)
    var
        AdvancedTextMgtTable_LT: Record "BET FN Advanced Text Mgt Tab";
        TableNotAllowedErr: Label 'Table %1 is not allowed for text recording.', Comment = '%1';
    begin
        if not AdvancedTextMgtTable_LT.Get(RecordRef.Number()) then
            Error(TableNotAllowedErr, RecordRef.Number());

        Sale_G := AdvancedTextMgtTable_LT.Sale and DocumentColumnsVisible_G;
        Purchase_G := AdvancedTextMgtTable_LT.Purchase and DocumentColumnsVisible_G;
        Service_G := AdvancedTextMgtTable_LT.Service and DocumentColumnsVisible_G;
    end;
}

