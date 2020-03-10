page 5138679 "Colour Position"
{
    // BEDAV FD 17.03.16 Actions überarbeitet

    Caption = 'Colour Position';
    DelayedInsert = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Colour Position";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Colour Position"; "Colour Position")
                {
                }
                field(Description; Description)
                {
                }
                field(Material; Material)
                {
                }
                field("No. of Textlines"; "No. of Textlines")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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
                    Caption = '&Text';
                    Image = Text;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Colour Position Text";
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
                    Caption = 'Copy colour positions from model';
                    Image = CopyFromTask;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+K';

                    trigger OnAction()
                    var
                        ColourPos_LT: Record "Colour Position";
                        ColourPos2_LT: Record "Colour Position";
                        ColourPosText_LT: Record "Colour Position Text";
                        ColourPosText2_LT: Record "Colour Position Text";
                        Item_LT: Record Item;
                        CanceldByUserErr: Label 'Canceled by user.';
                        CopyNotAllowedErr: Label 'You can not copy colour positions from item to itsself.';
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            if Item_LT."No." = "Item No." then
                                Error(CopyNotAllowedErr);

                            ColourPos_LT.Reset();
                            ColourPos_LT.SetRange("Item No.", Item_LT."No.");
                            if ColourPos_LT.Find('-') then
                                repeat
                                    ColourPos2_LT := ColourPos_LT;
                                    ColourPos2_LT."Item No." := "Item No.";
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
    }
}

