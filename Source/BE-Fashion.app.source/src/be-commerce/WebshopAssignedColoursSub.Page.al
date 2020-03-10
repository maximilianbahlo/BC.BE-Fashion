page 5407575 "Webshop Assigned Colours Sub"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    Caption = 'Webshop Assigned Colours Sub';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = ListPart;
    SourceTable = "Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Webshop Description"; WebshopDescription_G)
                {
                    Caption = 'Webshop Description';
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookUpDescription();
                    end;
                }
                field(Picture; Picture)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                }
                field("Webshop Colour"; "Webshop Colour")
                {
                }
                field("Webshop Colour Description"; "Webshop Colour Description")
                {
                }
                field("Nos. Seasons"; "Nos. Seasons")
                {
                    Visible = false;
                }
                field("Last Season"; "Last Season")
                {
                    Visible = false;
                }
                field(NOS; NOS)
                {
                }
                field("Restocking by"; "Restocking by")
                {
                }
                field("NOS Starting Date"; "NOS Starting Date")
                {
                }
                field("NOS Ending Date"; "NOS Ending Date")
                {
                }
                field("RGB Value"; "RGB Value")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        GetDescription();
    end;

    var
        WebshopDescription_G: Text[50];

    [Scope('OnPrem')]
    procedure GetDescription()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"Colours Assigned", "Item No.", "Colour Code", '', '', FieldNo("Colour Description"));
    end;

    [Scope('OnPrem')]
    procedure LookUpDescription()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Colours Assigned", "Item No.", "Colour Code", '', '', false, true, FieldNo("Colour Description"));
        CurrPage.Update(false);
    end;
}

