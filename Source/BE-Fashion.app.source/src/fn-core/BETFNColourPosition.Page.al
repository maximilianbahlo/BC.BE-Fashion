/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138679 "BET FN Colour Position"
{
    // BEDAV FD 17.03.16 Actions überarbeitet

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Colour Position';
    DelayedInsert = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Colour Position";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Colour Position"; Rec."Colour Position")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Position.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Material; Rec.Material)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Material.';
                }
                field("No. of Textlines"; Rec."No. of Textlines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Textlines.';
                }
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Position")
            {
                Caption = '&Position';
                action("&Text")
                {
                    ApplicationArea = All;
                    Caption = '&Text';
                    Tooltip = '&Text';
                    Image = Text;
                    RunObject = Page "BET FN Colour Position Text";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Position" = FIELD("Colour Position");
                    RunPageView = SORTING("Item No.", "Colour Position", "Line No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Copy colour positions from model")
                {
                    ApplicationArea = All;
                    Caption = 'Copy colour positions from model';
                    Tooltip = 'Copy colour positions from model';
                    Image = CopyFromTask;
                    ShortCutKey = 'Ctrl+K';

                    trigger OnAction()
                    var
                        ColourPos_LT: Record "BET FN Colour Position";
                        ColourPos2_LT: Record "BET FN Colour Position";
                        ColourPosText_LT: Record "BET FN Colour Position Text";
                        ColourPosText2_LT: Record "BET FN Colour Position Text";
                        Item_LT: Record Item;
                        CanceldByUserErr: Label 'Canceled by user.';
                        CopyNotAllowedErr: Label 'You can not copy colour positions from item to itsself.';
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            if Item_LT."No." = Rec."Item No." then
                                Error(CopyNotAllowedErr);

                            ColourPos_LT.Reset();
                            ColourPos_LT.SetRange("Item No.", Item_LT."No.");
                            if ColourPos_LT.Find('-') then
                                repeat
                                    ColourPos2_LT := ColourPos_LT;
                                    ColourPos2_LT."Item No." := Rec."Item No.";
                                    if not ColourPos2_LT.Insert() then
                                        ColourPos2_LT.Modify();

                                    ColourPosText_LT.Reset();
                                    ColourPosText_LT.SetRange("Item No.", ColourPos_LT."Item No.");
                                    ColourPosText_LT.SetRange("Colour Position", ColourPos_LT."Colour Position");
                                    if ColourPosText_LT.Find('-') then
                                        repeat
                                            ColourPosText2_LT := ColourPosText_LT;
                                            ColourPosText2_LT."Item No." := ColourPos2_LT."Item No.";
                                            if not ColourPosText2_LT.Insert() then
                                                ColourPosText2_LT.Modify();
                                        until ColourPosText_LT.Next() = 0;
                                until ColourPos_LT.Next() = 0;
                        end else
                            Error(CanceldByUserErr);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("Copy colour positions from model_Promoted"; "Copy colour positions from model")
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Text_Promoted"; "&Text")
                {
                }
            }
        }
    }
}

