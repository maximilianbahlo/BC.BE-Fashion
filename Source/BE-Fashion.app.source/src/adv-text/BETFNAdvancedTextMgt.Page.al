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
    SourceTableView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Language Code", "All Language Codes", "Starting Date", "Ending Date");

    layout
    {
        area(content)
        {
            group(Control5079202)
            {
                ShowCaption = false;
                field("OptionValueCaption_G[1]"; OptionValueCaption_G[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[1] [2];
                    Caption = 'Source No. 1';
                    Editable = false;
                    Visible = Source1Visible_G;
                }
                field("OptionValueCaption_G[2]"; OptionValueCaption_G[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[2] [2];
                    Caption = 'Source No. 2';
                    Editable = false;
                    Visible = Source2Visible_G;
                }
                field("OptionValueCaption_G[3]"; OptionValueCaption_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Option.';
                    CaptionClass = SourceArray_G[3] [2];
                    Caption = 'Source No. 3';
                    Editable = false;
                    Visible = Source3Visible_G;
                }
                field("OptionValueCaption_G[4]"; OptionValueCaption_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Option.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("All Language Codes"; Rec."All Language Codes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the All Language Codes.';
                }
                field("Text Category Code"; Rec."Text Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text Category Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Text Category Description"; Rec."Text Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text Category Description.';
                }
                field("Opt. Description"; Rec."Opt. Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Opt. Description.';
                }
                field("Section Type"; Rec."Section Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Section Type.';
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quote.';
                    Visible = Sale_G;
                }
                field("Sales Order"; Rec."Sales Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order.';
                    Visible = Sale_G;
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Blanket Order.';
                    Visible = Sale_G;
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Return Order.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quote.';
                    Visible = Purchase_G;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Blanket Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Return Order.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
            }
            part(FashionExtendedTextLines; "BET FN Advanced Text Mgt Lns")
            {
                ApplicationArea = All;
                SubPageLink = "Advanced Text Mgt. No." = FIELD("Entry No.");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(EditText)
            {
                ApplicationArea = All;
                Caption = 'Edit Text';
                Tooltip = 'Edit Text';
                Image = EditLines;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+E';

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
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetSource(SourceArray_G, TableNo_G);
        SetVisibility();
        Rec."All Language Codes" := true;
        Rec."Manually Text" := true;
    end;

    var
        SourceArray_G: array[4, 3] of Text;
        TableNo_G: Integer;
        TableCaption_G: Text;
        Source1Visible_G: Boolean;
        Source2Visible_G: Boolean;
        Source3Visible_G: Boolean;
        Source4Visible_G: Boolean;
        Caption_G: Text;
        DocumentColumnsVisible_G: Boolean;
        Sale_G: Boolean;
        Purchase_G: Boolean;
        Service_G: Boolean;
        OptionValueCaption_G: array[4] of Text;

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

    [Scope('OnPrem')]
    procedure EditFashionExtendedText(RecRef_PRR: RecordRef)
    var
        AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        i: Integer;
    begin
        AdvancedTextMgt_LC.FillAdvancedTextArray(RecRef_PRR, SourceArray_G, OptionValueCaption_G);

        TableNo_G := RecRef_PRR.Number();
        // Object_GT.Get(Object_GT.Type::Table, '', RecRef_PRR.Number());
        // Object_GT.CalcFields(Caption);
        // TableCaption_G := Object_GT.Caption;
        TableCaption_G := RecRef_PRR.Name();

        Rec.SetRange("Source Table", TableNo_G);
        for i := 1 to ArrayLen(SourceArray_G) do begin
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
        end;

        Rec.SetSource(SourceArray_G, TableNo_G);
        SetVisibility();
    end;

    [Scope('OnPrem')]
    procedure SetVisibility()
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(SourceArray_G) do begin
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
    end;

    [Scope('OnPrem')]
    procedure SetParameters(DocumentColumnsVisible_P: Boolean)
    begin
        DocumentColumnsVisible_G := DocumentColumnsVisible_P;
    end;

    [Scope('OnPrem')]
    procedure ManageColumns(RecRef_PRR: RecordRef)
    var
        AdvancedTextMgtTable_LT: Record "BET FN Advanced Text Mgt Tab";
        TableNotAllowedErr: Label 'Table %1 is not allowed for text recording.', Comment = '%1';
    begin
        if not AdvancedTextMgtTable_LT.Get(RecRef_PRR.Number()) then
            Error(TableNotAllowedErr, RecRef_PRR.Number());

        Sale_G := AdvancedTextMgtTable_LT.Sale and DocumentColumnsVisible_G;
        Purchase_G := AdvancedTextMgtTable_LT.Purchase and DocumentColumnsVisible_G;
        Service_G := AdvancedTextMgtTable_LT.Service and DocumentColumnsVisible_G;
    end;
}

