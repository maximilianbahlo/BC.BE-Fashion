/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5232581 "BET FN Assgd Wshg Lbls FactB"
{

    Caption = 'Assigned Washing Labels';
    CardPageId = "BET FN Assgd Wshg Lbls FactB";
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Washing Labels Assigned";
    ApplicationArea = All;
    SourceTableView = sorting(Sequence);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
#pragma warning disable AW0009
                field(Picture; Rec."Picture")
#pragma warning restore AW0009
                {
                }
                field("Washing Label Type"; Rec."Washing Label Type")
                {
                }
                field("Washing Label Description"; Rec."Washing Label Description")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Washing Labels")
            {
                Caption = 'Washing Labels';
                action(New)
                {
                    Caption = 'New';
                    ToolTip = 'New.';
                    Image = EditList;
                    RunObject = page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = field("Item No.");
                    RunPageMode = Create;
                    Visible = false;
                }
                action(Edit2)
                {
                    Caption = 'Edit';
                    ToolTip = 'Edit.';
                    Image = EditList;
                    RunObject = page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = field("Item No.");
                }
            }
        }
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

