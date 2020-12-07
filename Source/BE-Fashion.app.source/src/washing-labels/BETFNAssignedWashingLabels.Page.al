/// <summary>
/// [washing-labels]
/// Modules: 
/// </summary>
page 5079345 "BET FN Assigned Washing Labels"
{
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Model assigned Washing Labels';
    DataCaptionFields = "Item No.", "Washing Label Code";
    PageType = List;
    SourceTable = "BET FN Washing Labels Assigned";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Washing Label Code"; "Washing Label Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Label Code.';
                    Caption = 'Code';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Washing Label Type"; "Washing Label Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Label Type.';
                }
                field("Washing Label Description"; "Washing Label Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Label Description.';
                    Caption = 'Description';
                }
                field(Picture; Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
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

