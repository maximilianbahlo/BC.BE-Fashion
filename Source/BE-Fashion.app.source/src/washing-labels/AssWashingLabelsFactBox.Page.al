page 5232581 "Ass. Washing Labels FactBox"
{
    // BEDAV FD 17.03.16 Editable = No

    Caption = 'Model assigned Washing Labels';
    CardPageID = "Ass. Washing Labels FactBox";
    Editable = false;
    PageType = ListPart;
    SourceTable = "Washing Labels assigned";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Picture; Picture)
                {
                }
                field("Washing Label Type"; "Washing Label Type")
                {
                }
                field("Washing Label Description"; "Washing Label Description")
                {
                    Caption = 'Description';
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
                action("<Action1117300012>")
                {
                    Caption = 'New';
                    Image = EditList;
                    RunObject = Page "Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("Item No.");
                    RunPageMode = Create;
                    Visible = false;
                }
                action(Edit)
                {
                    Caption = 'Edit';
                    Image = EditList;
                    RunObject = Page "Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        PictureMgt_LC: Codeunit "Picture Mgt.";
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        PictureMgt_LC.GetWashingLabelPicture(RecRef_LRR);
        RecRef_LRR.SetTable(Rec);
    end;
}

