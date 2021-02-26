/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407576 "BET FN WS Vendor Colours"
{
    // [be-commerce]
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Webshop Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colour";

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Code.';
                }
                field("Vendor Colour Description"; Rec."Vendor Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Vendor Colours")
            {
                Caption = 'Vendor Colours';
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    Tooltip = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        LookUpDescription();
                    end;
                }
            }
        }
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
        WebshopDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Vendor Colour", Rec."Vendor No.", Rec."Vendor Colour Code", '', '', Rec.FieldNo("Vendor Colour Description"));
    end;

    [Scope('OnPrem')]
    procedure LookUpDescription()
    var
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Vendor Colour", Rec."Vendor No.", Rec."Vendor Colour Code", '', '', false, true, Rec.FieldNo("Vendor Colour Description"));
        CurrPage.Update(false);
    end;
}

