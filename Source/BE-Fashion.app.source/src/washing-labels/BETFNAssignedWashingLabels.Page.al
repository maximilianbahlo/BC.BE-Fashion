/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5079345 "BET FN Assigned Washing Labels"
{
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Model assigned Washing Labels';
    DataCaptionFields = "Item No.", "Washing Label Code";
    PageType = List;
    SourceTable = "BET FN Washing Labels Assigned";
    SourceTableView = sorting(Sequence);

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Washing Label Code"; Rec."Washing Label Code")
                {
                    ToolTip = 'Specifies the Washing Label Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Washing Label Type"; Rec."Washing Label Type")
                {
                    ToolTip = 'Specifies the Washing Label Type.';
                }
                field("Washing Label Description"; Rec."Washing Label Description")
                {
                    ToolTip = 'Specifies the Washing Label Description.';
                }
                field(Picture; Rec."Picture Media")
                {
                    ToolTip = 'Specifies the Picture.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        PictureMgt_LC: Codeunit "BET FN Picture Mgt";
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        PictureMgt_LC.GetWashingLabelPicture(RecRef_LRR);
        RecRef_LRR.SetTable(Rec);
    end;
}

