/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138679 "BET FN Colour Position"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Colour Position';
    DelayedInsert = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Colour Position";
    Extensible = true;
    Permissions = tabledata "BET FN Colour Position" = rmi,
                      tabledata "BET FN Colour Position Text" = rmi,
                      tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Colour Position"; Rec."Colour Position")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Material; Rec.Material)
                {
                }
                field("No. of Textlines"; Rec."No. of Textlines")
                {
                }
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Position")
            {
                Caption = 'Position';
                action("&Text")
                {
                    Caption = 'Text';
                    ToolTip = 'Text';
                    Image = Text;
                    RunObject = page "BET FN Colour Position Text";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Position" = field("Colour Position");
                    RunPageView = sorting("Item No.", "Colour Position", "Line No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Copy colour positions from model")
                {
                    Caption = 'Copy colour positions from model';
                    ToolTip = 'Copy colour positions from model';
                    Image = CopyFromTask;
                    ShortcutKey = 'Ctrl+K';

                    trigger OnAction()
                    var
                        ColourPos2_LT: Record "BET FN Colour Position";
                        ColourPos_LT: Record "BET FN Colour Position";
                        ColourPosText2_LT: Record "BET FN Colour Position Text";
                        ColourPosText_LT: Record "BET FN Colour Position Text";
                        Item_LT: Record Item;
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
                            Error('');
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

