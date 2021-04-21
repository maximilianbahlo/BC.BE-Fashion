page 5079418 "BET FN DragDrop Area"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                usercontrol(DragDrop; "BET FN Drag Drop")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.DragDrop.Create();
                    end;

                    trigger OnFileDropBegin(data: Text)
                    begin
                        Clear(BETFNFileDropManagement);
                        BETFNFileDropManagement.FileDropBegin(data);
                        CurrPage.DragDrop.ReadyForData(data);
                    end;

                    trigger OnFileDrop(data: Text)
                    begin
                        BETFNFileDropManagement.FileDrop(data);
                        CurrPage.DragDrop.ReadyForData(BETFNFileDropManagement.GetCurrentFileName());
                    end;

                    trigger OnFileDropEnd()
                    begin
                        BETFNFileDropManagement.FileDropEnd();
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }

    var
        BETFNFileDropManagement: Codeunit "BET FN FileDropManagement";
}