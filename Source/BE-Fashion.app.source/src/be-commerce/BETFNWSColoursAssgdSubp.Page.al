/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407575 "BET FN WS Colours Assgd Subp"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    Caption = 'Webshop Assigned Colours Sub';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = ListPart;
    SourceTable = "BET FN Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Webshop Description"; WebshopDescription_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Description.';
                    Caption = 'Webshop Description';
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookUpDescription();
                    end;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Webshop Colour"; Rec."Webshop Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Colour.';
                }
                field("Webshop Colour Description"; Rec."Webshop Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Colour Description.';
                }
                field("Nos. Seasons"; Rec."Nos. Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of seasons.';
                    Visible = false;
                }
                field("Last Season"; Rec."Last Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Season.';
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how the item will be restocked.';
                }
                field("NOS Starting Date"; Rec."NOS Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Starting Date.';
                }
                field("NOS Ending Date"; Rec."NOS Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Ending Date.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value.';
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
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Colours Assigned", Rec."Item No.", Rec."Colour Code", '', '', Rec.FieldNo("Colour Description"));
    end;

    [Scope('OnPrem')]
    procedure LookUpDescription()
    var
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Colours Assigned", Rec."Item No.", Rec."Colour Code", '', '', false, true, Rec.FieldNo("Colour Description"));
        CurrPage.Update(false);
    end;
}

