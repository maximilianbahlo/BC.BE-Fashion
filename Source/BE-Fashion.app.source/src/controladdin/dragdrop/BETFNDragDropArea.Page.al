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

                    trigger OnInitializeTransfer(Filename: Text)
                    begin
                        Clear(BETFNFileDropManagement);
                        BETFNFileDropManagement.InitializeTransfer(Filename);
                        CurrPage.DragDrop.Transfer(Filename);
                    end;

                    trigger OnTransfer(Data: Text)
                    begin
                        BETFNFileDropManagement.Transfer(Data);
                        CurrPage.DragDrop.Transfer(BETFNFileDropManagement.GetCurrentFileName());
                    end;

                    trigger OnFinalizeTransfer()
                    begin
                        BETFNFileDropManagement.FinalizeTransfer();
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }

    var
        BETFNFileDropManagement: Codeunit "BET FN FileDropManagement";
}
