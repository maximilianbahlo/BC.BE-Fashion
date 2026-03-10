/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
page 5232581 "BET FN Assgd Wshg Lbls FactB"
{

    Caption = 'Washing Labels';
    Editable = false;
    DeleteAllowed = false;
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
                field("Washing Label Code"; Rec."Washing Label Code")
                {
                    Caption = 'Code';
                    Visible = false;
                }
#pragma warning disable AW0009
                field(Picture; Rec."Picture")
#pragma warning restore AW0009
                {
                    Caption = '', Locked = true;
                    Width = 1;
                }
                field("Washing Label Type"; Rec."Washing Label Type")
                {
                }
                field("Washing Label Description"; Rec."Washing Label Description")
                {
                    Caption = 'Description';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AssignWashingLabelAction)
            {
                Caption = 'Assign Washing Label';
                ToolTip = 'Assign a new washing label to the current item.';
                Image = Add;

                trigger OnAction()
                begin
                    AssignWashingLabel();
                end;
            }
            action(EditAssignedWashingLabels)
            {
                Caption = 'Washing Labels';
                ToolTip = 'View and edit assigned washing labels for this item.';
                Image = EditList;
                RunObject = page "BET FN Assigned Washing Labels";
                RunPageLink = "Item No." = field("Item No.");
            }
            group("Washing Labels")
            {
                Caption = 'Washing Labels';
                ObsoleteState = Pending;
                ObsoleteReason = '#48116 Pending removal - not used anymore (will be removed in version 30.4)';
                ObsoleteTag = '27.4';
                Visible = false;
                action(New)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48116 Pending removal - not used anymore (will be removed in version 30.4)';
                    ObsoleteTag = '27.4';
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48116 Pending removal - not used anymore (will be removed in version 30.4)';
                    ObsoleteTag = '27.4';
                    Visible = false;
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

    local procedure AssignWashingLabel()
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
        BETFNWashingLabelsAssigned: Record "BET FN Washing Labels Assigned";
        CurrentItemNo: Code[20];
        ItemNoMissingErr: Label 'The current item could not be determined.';
        WashingLabelAlreadyAssignedMsg: Label 'Washing label %1 is already assigned to item %2.', Comment = '%1 = Washing Label Code, %2 = Item No';
    begin
        CurrentItemNo := GetCurrentItemNo();
        if CurrentItemNo = '' then
            Error(ItemNoMissingErr);

        if Page.RunModal(Page::"BET FN Washing Labels", BETFNWashingLabels) <> Action::LookupOK then
            exit;

        if BETFNWashingLabelsAssigned.Get(CurrentItemNo, BETFNWashingLabels.Code) then begin
            Message(WashingLabelAlreadyAssignedMsg, BETFNWashingLabels.Code, CurrentItemNo);
            exit;
        end;

        BETFNWashingLabelsAssigned.Init();
        BETFNWashingLabelsAssigned.Validate("Item No.", CurrentItemNo);
        BETFNWashingLabelsAssigned.Validate("Washing Label Code", BETFNWashingLabels.Code);
        BETFNWashingLabelsAssigned.Insert(true);

        CurrPage.Update(false);
    end;

    local procedure GetCurrentItemNo(): Code[20]
    begin
        if Rec."Item No." <> '' then
            exit(Rec."Item No.");

        if Rec.GetRangeMin("Item No.") <> '' then
            exit(Rec.GetRangeMin("Item No."));
    end;
}

