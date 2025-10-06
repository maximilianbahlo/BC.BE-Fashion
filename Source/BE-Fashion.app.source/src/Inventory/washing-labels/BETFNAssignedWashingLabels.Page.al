/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5079345 "BET FN Assigned Washing Labels"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Model assigned Washing Labels';
    DataCaptionFields = "Item No.", "Washing Label Code";
    PageType = List;
    SourceTable = "BET FN Washing Labels Assigned";
    SourceTableView = sorting(Sequence);
    Extensible = true;
    Permissions = tabledata "BET FN Washing Labels" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field("Washing Label Code"; Rec."Washing Label Code")
                {
                    trigger OnValidate()
                    var
                        BETFNWashingLabels: Record "BET FN Washing Labels";
                    begin
                        BETFNWashingLabels.Get(Rec."Washing Label Code");
                        Rec.Sequence := BETFNWashingLabels.Sequence;
                        CurrPage.Update();
                    end;
                }
#pragma warning disable AW0009
                field("Picture Media"; Rec.Picture)
#pragma warning restore AW0009
                {
                }
                field("Washing Label Type"; Rec."Washing Label Type")
                {
                }
                field("Washing Label Description"; Rec."Washing Label Description")
                {
                }
                field(Picture; Rec."Picture Media")
                {
                    ObsoleteTag = '25.2';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Showing media in a list is not supported.';
                }
                field(Sequence; Rec.Sequence)
                {
                    Editable = false;
                    Visible = false;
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

