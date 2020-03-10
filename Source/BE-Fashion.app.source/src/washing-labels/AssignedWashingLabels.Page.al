page 5079345 "Assigned Washing Labels"
{
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz

    Caption = 'Model assigned Washing Labels';
    DataCaptionFields = "Item No.", "Washing Label Code";
    PageType = List;
    SourceTable = "Washing Labels assigned";
    SourceTableView = SORTING(Sequence);

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Washing Label Code"; "Washing Label Code")
                {
                    Caption = 'Code';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Washing Label Type"; "Washing Label Type")
                {
                }
                field("Washing Label Description"; "Washing Label Description")
                {
                    Caption = 'Description';
                }
                field(Picture; Picture)
                {
                }
            }
        }
    }

    actions
    {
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

