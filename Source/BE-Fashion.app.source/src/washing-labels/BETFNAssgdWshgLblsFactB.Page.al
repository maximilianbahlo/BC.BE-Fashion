/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5232581 "BET FN Assgd Wshg Lbls FactB"
{
    // BEDAV FD 17.03.16 Editable = No

    Caption = 'Assigned Washing Labels';
    CardPageID = "BET FN Assgd Wshg Lbls FactB";
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Washing Labels Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("Washing Label Type"; Rec."Washing Label Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Label Type.';
                }
                field("Washing Label Description"; Rec."Washing Label Description")
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Tooltip = 'Specifies the Washing Label Description.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action1117300002>")
            {
                Caption = '&Washing Labels';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Washing Labels';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("<Action1117300012>")
                {
                    ApplicationArea = All;
                    Caption = 'New';
                    Tooltip = 'New';
                    Image = EditList;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action New';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("Item No.");
                    RunPageMode = Create;
                }
                action(Edit)
                {
                    ApplicationArea = All;
                    Caption = 'Edit';
                    Tooltip = 'Edit';
                    Image = EditList;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Edit2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }
            }
            group("Washing Labels")
            {
                Caption = 'Washing Labels';
                action(New)
                {
                    ApplicationArea = All;
                    Caption = 'New';
                    Tooltip = 'New.';
                    Image = EditList;
                    RunObject = Page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("Item No.");
                    RunPageMode = Create;
                    Visible = false;
                }
                action(Edit2)
                {
                    ApplicationArea = All;
                    Caption = 'Edit';
                    Tooltip = 'Edit.';
                    Image = EditList;
                    RunObject = Page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("Item No.");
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

