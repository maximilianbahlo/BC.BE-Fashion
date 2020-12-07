/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
page 5079337 "BET FN Purchase Photo"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Purchase Photo';
    PageType = Card;

    layout
    {
        area(content)
        {
            label(Control1117300000)
            {
                ApplicationArea = All;
                CaptionClass = Format(Comments_G);
                Editable = false;
                ShowCaption = false;
                Style = Strong;
                StyleExpr = TRUE;
            }
            label(Control1117300003)
            {
                ApplicationArea = All;
                // CaptionClass = Format(StatusComments_G);
                Editable = false;
                ShowCaption = false;
            }
            field("Time Var"; TimeVar_G)
            {
                ApplicationArea = All;
                Editable = false;
                ShowCaption = false;
            }
            field("Progress Var"; ProgressVar_G)
            {
                ApplicationArea = All;
                ExtendedDatatype = Ratio;
                ShowCaption = false;
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        PhotoForItemLbl: Label 'Photo for Item %1.', Comment = '%1';
    // DeletePhotoInTempFolderErr: Label 'You have to delete the fotos in the temp-folder.';
    // DeletePhotosQst: Label 'There are photos on the camera. They need to be deleted. Delete them?';
    begin
        UserSetup_GT.Get(UserId());
        UserSetup_GT.TestField("BET FN Photo Camera Path");
        PDMSetup_GT.Get();
        PDMSetup_GT.TestField("Photo Path");

        FileTab_GT.Reset();
        FileTab_GT.SetRange(Path, 'c:\');
        FileTab_GT.Find('-');

        /* USC...
        IF PictureManagement_GC.CheckDir(PDMSetup_GT."Temp Photo Path") then begin
          FileTab_GT.SetRange(Path,PDMSetup_GT."Temp Photo Path");
          FileTab_GT.SetRange("Is a file",TRUE);
          FileTab_GT.SetFilter(Name,'%1|%2','@*.jpg','@*.jpeg');
          IF FileTab_GT.Find('-') then begin
            IF Confirm(DeletePhotosQst,FALSE) THEN
              REPEAT
                ERASE(FileTab_GT.Path + FileTab_GT.Name);
              until FileTab_GT.Next() = 0
            ELSE
              Error(DeletePhotoInTempFolderErr);
          end;
        end;
        */

        if (ItemNo_G <> '') then
            Comments_G := StrSubstNo(PhotoForItemLbl, ItemNo_G)
        else
            Comments_G := StrSubstNo(PhotoForItemLbl, VendItemNo_G);

        TimeVar_G := WaitingLbl + ' 00:00:00';
        StartTime_G := Time();

        SetCounter();

    end;

    var
        UserSetup_GT: Record "User Setup";
        PDMSetup_GT: Record "BET FN PDM Setup";
        FileTab_GT: Record File;
        ItemNo_G: Code[20];
        VendItemNo_G: Code[30];
        OrderNo_G: Code[20];
        Comments_G: Text[50];
        // StatusComments_G: Text[50];
        TimeVar_G: Text[30];
        StartTime_G: Time;
        Cnt_G: Integer;
        ProgressVar_G: Integer;
        WaitingLbl: Label 'Waiting:';

    [Scope('OnPrem')]
    procedure ParamTransfer(ItemNo_P: Code[20]; VendorItemNo_P: Code[30]; OrderNo_P: Code[20])
    begin
        ItemNo_G := ItemNo_P;
        VendItemNo_G := VendorItemNo_P;
        OrderNo_G := OrderNo_P;
    end;

    local procedure UpdateWaiting(StartTime_P: Time; Time_P: Time): Text[30]
    var
        Sec_L: Integer;
        Min_L: Integer;
        Hour_L: Integer;
        Int_L: Integer;
    begin
        Int_L := (Time_P - StartTime_P) div 1000;
        Sec_L := Int_L mod 60;
        Hour_L := Int_L div 3600;
        Min_L := (Int_L div 60) - (Hour_L * 60);
        exit(Format(Hour_L, 2, '<Integer,2><Filler Character,0>') + ':' +
             Format(Min_L, 2, '<Integer,2><Filler Character,0>') + ':' +
             Format(Sec_L, 2, '<Integer,2><Filler Character,0>'));
    end;

    [Scope('OnPrem')]
    procedure SetCounter()
    var
        FileTab_LT: Record File;
        JPGFilter_L: Text[1024];
        JPEGFilter_L: Text[1024];
    begin
        Cnt_G := 0;

        FileTab_LT.Reset();
        FileTab_LT.SetRange(Path, 'c:\');
        FileTab_LT.Find('-');
        FileTab_LT.SetRange(Path, PDMSetup_GT."Photo Path");
        FileTab_LT.SetRange("Is a file", true);
        if OrderNo_G <> '' then begin
            JPGFilter_L := '@_' + VendItemNo_G + '_' + OrderNo_G + '_*.jpg';
            JPEGFilter_L := '@_' + VendItemNo_G + '_' + OrderNo_G + '_*.jpeg';

            FileTab_LT.SetFilter(Name, '%1|%2', JPGFilter_L, JPEGFilter_L);
            if FileTab_LT.Find('+') then
                case UpperCase(CopyStr(FileTab_LT.Name, StrLen(FileTab_LT.Name) - 3, 4)) of
                    '.JPG':
                        Evaluate(Cnt_G, CopyStr(FileTab_LT.Name, StrLen(FileTab_LT.Name) - 5, 2));
                    'JPEG':
                        Evaluate(Cnt_G, CopyStr(FileTab_LT.Name, StrLen(FileTab_LT.Name) - 6, 2));
                end;
        end else begin
            JPGFilter_L := '@' + ItemNo_G + '___*.jpg';
            JPEGFilter_L := '@' + ItemNo_G + '___*.jpeg';

            FileTab_LT.SetFilter(Name, '%1|%2', JPGFilter_L, JPEGFilter_L);
            if FileTab_LT.Find('+') then
                case UpperCase(CopyStr(FileTab_LT.Name, StrLen(FileTab_LT.Name) - 3, 4)) of
                    '.JPG':
                        Evaluate(Cnt_G, CopyStr(FileTab_LT.Name, StrLen(FileTab_LT.Name) - 5, 2));
                    'JPEG':
                        Evaluate(Cnt_G, CopyStr(FileTab_LT.Name, StrLen(FileTab_LT.Name) - 6, 2));
                end;
        end;
    end;

    local procedure OnTimer()
    var
        // MaxC_L: Integer;
        // CurrC_L: Integer;
        CloseForm_L: Boolean;
    // CamCurrNotAvailLbl: Label 'The camera is currently not available.';
    // CamAvailableLbl: Label 'The camera is available.';
    begin
        TimeVar_G := WaitingLbl + ' ' + UpdateWaiting(StartTime_G, Time());
        CurrPage.Update();

        if CloseForm_L then
            CurrPage.Close();

        CloseForm_L := false;

        FileTab_GT.Reset();
        FileTab_GT.SetRange(Path, 'c:\');
        FileTab_GT.Find('-');
        /* USC...
        IF PictureManagement_GC.CheckDir(UserSetup_GT."Photo Camera Path") then begin
          StatusComments_G := CamAvailableLbl;
          FileTab_GT.SetRange(Path,UserSetup_GT."Photo Camera Path");
          FileTab_GT.SetRange("Is a file",TRUE);
          FileTab_GT.SetFilter(Name,'%1|%2','@*.jpg','@*.jpeg');
          IF FileTab_GT.Find('-') then begin
            MaxC_L := FileTab_GT.COUNT;
            CurrC_L := 0;
            REPEAT
              CurrC_L += 1;
              ProgressVar_G := Round(10000 / MaxC_L * CurrC_L,1);
              SetCounter();
              Cnt_G += 1;
        
              IF PictureManagement_GC.CheckDir(PDMSetup_GT."Temp Photo Path") then begin
                RENAME(FileTab_GT.Path + FileTab_GT.Name,PDMSetup_GT."Temp Photo Path" + FileTab_GT.Name);
                CASE PictureManagement_GC.ConfirmPicture(PDMSetup_GT."Temp Photo Path" + FileTab_GT.Name) OF
                  1:
                    RENAME(PDMSetup_GT."Temp Photo Path" + FileTab_GT.Name,PDMSetup_GT."Photo Path" + ItemNo_G + '_' +
        VendItemNo_G + '_' +
                           OrderNo_G + '_' + Format(Cnt_G,2,'<Integer,2><Filler Character,0>') + '.jpg');
                  0:
                    ERASE(PDMSetup_GT."Temp Photo Path" + FileTab_GT.Name);
                  99:
                    BEGIN
                      Commit();
                      CurrPage.Close();
                      Sleep(2000);
                    end;
                end;
              end else begin
                CASE PictureManagement_GC.ConfirmPicture(FileTab_GT.Path + FileTab_GT.Name) OF
                  1:
                    RENAME(FileTab_GT.Path + FileTab_GT.Name,PDMSetup_GT."Photo Path" + ItemNo_G + '_' + VendItemNo_G + '_' +
                           OrderNo_G + '_' + Format(Cnt_G,2,'<Integer,2><Filler Character,0>') + '.jpg');
                  0:
                    ERASE(FileTab_GT.Path + FileTab_GT.Name);
                  99:
                    BEGIN
                      Commit();
                      CurrPage.Close();
                      Sleep(2000);
                    end;
                end;
              end;
            until (FileTab_GT.Next() = 0) OR CloseForm_L;
            StatusComments_G := CamAvailableLbl;
          end else begin
            FileTab_GT.SetRange("Is a file");
            FileTab_GT.SetRange(Name);
            if not FileTab_GT.Find('-') THEN
              StatusComments_G := CamCurrNotAvailLbl
            ELSE
              StatusComments_G := CamAvailableLbl;
          end;
        END ELSE
          StatusComments_G := CamCurrNotAvailLbl;
        */

        ProgressVar_G := 0;

    end;
}

