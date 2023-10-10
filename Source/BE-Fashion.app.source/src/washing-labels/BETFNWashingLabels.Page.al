/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5079344 "BET FN Washing Labels"
{
    // USC 28.07.11 neue Pflegesymbole-Page
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz
    // beterna KWE 25.04.19 - Code-Isolierung: OnInsertRecord - CreateBitmap() entfernt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Washing Labels';
    PageType = List;
    SourceTable = "BET FN Washing Labels";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;

                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("Washing Type"; Rec."Washing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Long Text"; Rec."Long Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Long Text.';
                }
                field("Picture Text"; Rec."Picture Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture Text.';
                    Visible = false;
                }
                field(Fontsize; Rec.Fontsize)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fontsize.';
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                    Visible = false;
                }
                field(Height; Rec.Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                    Visible = false;
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
            }
            group(Control1117300002)
            {
                ShowCaption = false;

                field(Picture_big; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.TransferFields(xRec, false);
        Rec.Description := '';
        Rec."Long Text" := '';
        Rec."Picture Text" := '';
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

