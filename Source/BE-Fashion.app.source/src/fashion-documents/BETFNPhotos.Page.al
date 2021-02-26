/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5079338 "BET FN Photos"
{
    // BEDAV DAN 15.04.2014 Wiederhergestellt für [fashion-documents]
    // beterna KWE 26.04.19 - Code-Isolierung: OnAfterGetCurrRecord() entfernt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Local Documents';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = File;

    layout
    {
        area(content)
        {
            group(Setup)
            {
                Caption = 'Setup';
                field(DeleteAfterImport; DeleteAfterImport_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DeleteAfterImport.';
                    Caption = 'Delete file after import automatically';
                }
            }
            repeater(Control1117300000)
            {
                Editable = false;
                ShowCaption = false;
                field(Path; Rec.Path)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Path.';
                    Visible = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
            }
        }
        area(factboxes)
        {
            part(AttachPrev; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
            }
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
        area(processing)
        {
            action(TakeOver)
            {
                ApplicationArea = All;
                Caption = 'Take &over';
                Tooltip = 'Take &over';
                Image = Copy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SaveTheDocument();
                end;
            }
            action("&Delete")
            {
                ApplicationArea = All;
                Caption = '&Delete';
                Tooltip = '&Delete';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    DeleteTheDocument(true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        Rec.SetRange(Path, 'c:\');
        if Rec.Find('-') then;

        Rec.Reset();
        if AssignFromUserPath_G then begin
            UserSetup_GT.Get(UserId());
            UserSetup_GT.TestField(UserSetup_GT."BET FN Photo Camera Path");
            if FileMgt_LC.ClientDirectoryExists(UserSetup_GT."BET FN Photo Camera Path") then begin
                Rec.FilterGroup(2);
                Rec.SetRange(Path, UserSetup_GT."BET FN Photo Camera Path");
                Rec.SetRange("Is a file", true);
                //SetFilter(Name,'%1|%2','@' + '*.jpg','@' + '*.jpeg');
                if Rec.Find('-') then;
                Rec.FilterGroup(0);
            end else begin
                CurrPage.Close();
                Message(PhotoFolderDoesNotExistErr, UserSetup_GT."BET FN Photo Camera Path");
            end;
        end else begin
            PDMSetup_GT.Get();
            PDMSetup_GT.TestField("Photo Path");
            if FileMgt_LC.ClientDirectoryExists(PDMSetup_GT."Photo Path") then begin
                Rec.FilterGroup(2);
                Rec.SetRange(Path, PDMSetup_GT."Photo Path");
                Rec.SetRange("Is a file", true);
                //SetFilter(Name,'%1|%2','@' + ItemNo_G + '*.jpg','@' + ItemNo_G + '*.jpeg');
                if Rec.Find('-') then;
                Rec.FilterGroup(0);
            end else begin
                CurrPage.Close();
                Message(PhotoFolderDoesNotExistErr, PDMSetup_GT."Photo Path")
            end;
        end;
    end;

    var
        PDMSetup_GT: Record "BET FN PDM Setup";
        UserSetup_GT: Record "User Setup";
        FileMgt_LC: Codeunit "File Management";
        ItemNo_G: Code[20];
        VendItemNo_G: Code[30];
        OrderNo_G: Code[20];
        AssignFromUserPath_G: Boolean;
        PleaseWaitLbl: Label 'Please wait...\@@@@@@@@@@@@@@@1@.';
        // Text003_G: Label 'Camera not connected.';
        PhotoFolderDoesNotExistErr: Label 'The Photo Folder does not exist: %1.', Comment = '%1';
        CntGlobGlob_G: Integer;
        MarkPhotosToAssignMsg: Label 'Please mark the Photos that you want to assign.';
        TableNo_G: Integer;
        SourceArray_G: array[4, 3] of Text;
        DeleteAfterImport_G: Boolean;

    [Scope('OnPrem')]
    procedure ParamTrans(ItemNo_P: Code[20]; VendItemNo_P: Code[30]; OrderNo_P: Code[20]; AssignOption_P: Boolean)
    begin
        ItemNo_G := ItemNo_P;
        OrderNo_G := OrderNo_P;
        VendItemNo_G := VendItemNo_P;
        AssignFromUserPath_G := AssignOption_P;
    end;

    [Scope('OnPrem')]
    procedure SaveThePictures()
    var
        PDMSetup_LT: Record "BET FN PDM Setup";
    // Window_L: Dialog;
    // CurrC_L: Integer;
    // MaxC_L: Integer;
    begin
        PDMSetup_LT.Get();
        PDMSetup_LT.TestField("Photo Path");
        /* USC...
        IF PictureManagement_GC.CheckDir(PDMSetup_LT."Photo Path") then begin
          MarkedOnly(true);
          IF Find('-') then begin
            MaxC_L := Count();
            CurrC_L := 0;
            Window_L.OPEN(Text001_G);
            SetCounter();
            REPEAT
              CurrC_L += 1;
              Window_L.Update(1,ROUND(10000 / MaxC_L * CurrC_L,1));
              CntGlobGlob_G += 1;
              File.Rename(Path + Name,PDMSetup_LT."Photo Path" + ItemNo_G + '_' + VendItemNo_G + '_' +
                                       OrderNo_G + '_' + Format(CntGlobGlob_G,2,'<Integer,2><Filler Character,0>') + '.jpg');
            until NEXT = 0;
            Window_L.Close();
          END ELSE
            Message(Text011_G);
          MarkedOnly(false);
          FILTERGROUP(2);
          SETRANGE(Path,'c:\');
          IF Find('-') THEN;
        
          SETRANGE(Path,UserSetup_GT."Photo Camera Path");
          SETRANGE("Is a file",TRUE);
          SetFilter(Name,'%1|%2','@' + '*.jpg','@' + '*.jpeg');
          IF Find('-') THEN;
          FILTERGROUP(0);
        END ELSE
          Error(Text010_G,PDMSetup_LT."Photo Path");
        */

    end;

    [Scope('OnPrem')]
    procedure DeleteThePicture()
    var
        Window_L: Dialog;
        CurrC_L: Integer;
        MaxC_L: Integer;
    begin
        Rec.MarkedOnly(true);
        if Rec.Find('-') then begin
            MaxC_L := Rec.Count();
            CurrC_L := 0;
            Window_L.Open(PleaseWaitLbl);
            repeat
                CurrC_L += 1;
                Window_L.Update(1, Round(10000 / MaxC_L * CurrC_L, 1));
                CntGlobGlob_G += 1;
                Erase(Rec.Path + Rec.Name);
            until Rec.Next() = 0;
            Window_L.Close();
        end else
            Message(MarkPhotosToAssignMsg);
        Rec.MarkedOnly(false);

        Rec.Reset();
        Rec.SetRange(Path, 'c:\');
        if Rec.Find('-') then;

        Rec.Reset();
        if AssignFromUserPath_G then
            UserSetup_GT.Get(UserId())
        /* USC...
        IF PictureManagement_GC.CheckDir(UserSetup_GT."Photo Camera Path") then begin
          FILTERGROUP(2);
          SETRANGE(Path,UserSetup_GT."Photo Camera Path");
          SETRANGE("Is a file",TRUE);
          SetFilter(Name,'%1|%2','@' + '*.jpg','@' + '*.jpeg');
          IF Find('-') THEN;
          FILTERGROUP(0);
        end else begin
          CurrPage.Close();
          Message(Text003_G);
        end;
        */
        else begin
            PDMSetup_GT.Get();
            PDMSetup_GT.TestField("Photo Path");
            //     if ItemNo_G <> '' then begin
            //         /* USC ...
            //         IF PictureManagement_GC.CheckDir(PDMSetup_GT."Photo Path") then begin
            //           FILTERGROUP(2);
            //           SETRANGE(Path,PDMSetup_GT."Photo Path");
            //           SETRANGE("Is a file",TRUE);
            //           SetFilter(Name,'%1|%2','@' + ItemNo_G + '*.jpg','@' + ItemNo_G + '*.jpeg');
            //           IF Find('-') THEN;
            //           FILTERGROUP(0);
            //         end else begin
            //           CurrPage.Close();
            //           Message(Text010_G,PDMSetup_GT."Photo Path")
            //         end;
            //         */
            //     end else
            //         if (VendItemNo_G <> '') and (OrderNo_G <> '') then begin
            //             /* USC...
            //             IF PictureManagement_GC.CheckDir(PDMSetup_GT."Photo Path") then begin
            //               FILTERGROUP(2);
            //               SETRANGE(Path,PDMSetup_GT."Photo Path");
            //               SETRANGE("Is a file",TRUE);
            //               SetFilter(Name,'%1|%2','@_' + VendItemNo_G + '_' + OrderNo_G + '*.jpg',
            //                                      '@_' + VendItemNo_G + '_' + OrderNo_G + '*.jpeg');
            //               IF Find('-') THEN;
            //               FILTERGROUP(0);
            //             end else begin
            //               CurrPage.Close();
            //               Message(Text010_G,PDMSetup_GT."Photo Path")
            //             end;
            //             */
            //         end;
        end;

    end;

    [Scope('OnPrem')]
    procedure SetCounter()
    var
        PDMSetup_LT: Record "BET FN PDM Setup";
        File_LT: Record File;
        JPGFilter_L: Text[255];
        JPEGFilter_L: Text[255];
    begin
        CntGlobGlob_G := 0;
        PDMSetup_LT.Get();

        File_LT.Reset();
        File_LT.SetRange(Path, 'c:\');
        File_LT.Find('-');
        File_LT.SetRange(Path, PDMSetup_LT."Photo Path");
        File_LT.SetRange("Is a file", true);
        if OrderNo_G <> '' then begin
            JPGFilter_L := '@_' + VendItemNo_G + '_' + OrderNo_G + '_*.jpg';
            JPEGFilter_L := '@_' + VendItemNo_G + '_' + OrderNo_G + '_*.jpeg';

            File_LT.SetFilter(Name, '%1|%2', JPGFilter_L, JPEGFilter_L);
            if File_LT.Find('+') then
                case UpperCase(CopyStr(File_LT.Name, StrLen(File_LT.Name) - 3, 4)) of
                    '.JPG':
                        Evaluate(CntGlobGlob_G, CopyStr(File_LT.Name, StrLen(File_LT.Name) - 5, 2));
                    'JPEG':
                        Evaluate(CntGlobGlob_G, CopyStr(File_LT.Name, StrLen(File_LT.Name) - 6, 2));
                end;
        end else begin
            JPGFilter_L := '@' + ItemNo_G + '___*.jpg';
            JPEGFilter_L := '@' + ItemNo_G + '___*.jpeg';

            File_LT.SetFilter(Name, '%1|%2', JPGFilter_L, JPEGFilter_L);
            if File_LT.Find('+') then
                case UpperCase(CopyStr(File_LT.Name, StrLen(File_LT.Name) - 3, 4)) of
                    '.JPG':
                        Evaluate(CntGlobGlob_G, CopyStr(File_LT.Name, StrLen(File_LT.Name) - 5, 2));
                    'JPEG':
                        Evaluate(CntGlobGlob_G, CopyStr(File_LT.Name, StrLen(File_LT.Name) - 6, 2));
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure ParamTransFNDoc(TableNo_P: Integer; SourceField1_P: Text; SourceField2_P: Text; SourceField3_P: Text; SourceField4_P: Text; AssignFromUserPath_P: Boolean)
    begin
        TableNo_G := TableNo_P;
        SourceArray_G[1] [3] := SourceField1_P;
        SourceArray_G[2] [3] := SourceField2_P;
        SourceArray_G[3] [3] := SourceField3_P;
        SourceArray_G[4] [3] := SourceField4_P;
        AssignFromUserPath_G := AssignFromUserPath_P;
    end;

    [Scope('OnPrem')]
    procedure SaveTheDocument()
    var
        File_LT: Record File;
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        Window_L: Dialog;
        CurrC_L: Integer;
        MaxC_L: Integer;
        ImportFilesQst: Label 'Import %1 files?', Comment = '%1';
        Filename_L: Text;
    begin
        CurrPage.SetSelectionFilter(File_LT);
        if not Confirm(ImportFilesQst, false, File_LT.Count()) then
            exit;

        File_LT.FindSet();
        MaxC_L := Rec.Count();
        CurrC_L := 0;
        Window_L.Open(PleaseWaitLbl);
        SetCounter();
        repeat
            CurrC_L += 1;
            Window_L.Update(1, Round(10000 / MaxC_L * CurrC_L, 1));
            CntGlobGlob_G += 1;

            Filename_L := File_LT.Path + '/' + File_LT.Name;
            FashionDocumentMgt_LC.ImportNewFileWithSourceArray(SourceArray_G, TableNo_G);
        until File_LT.Next() = 0;
        Window_L.Close();

        if DeleteAfterImport_G then
            DeleteTheDocument(false);
    end;

    [Scope('OnPrem')]
    procedure DeleteTheDocument(Prompt_P: Boolean)
    var
        File_LT: Record File;
        Window_L: Dialog;
        CurrC_L: Integer;
        MaxC_L: Integer;
        DeleteFilesQst: Label 'Delete %1 files?', Comment = '%1';
        Filename_L: Text;
    begin
        CurrPage.SetSelectionFilter(File_LT);
        if Prompt_P then
            if not Confirm(DeleteFilesQst, false, File_LT.Count()) then
                exit;

        File_LT.FindSet();
        MaxC_L := Rec.Count();
        CurrC_L := 0;
        Window_L.Open(PleaseWaitLbl);
        SetCounter();
        repeat
            CurrC_L += 1;
            Window_L.Update(1, Round(10000 / MaxC_L * CurrC_L, 1));
            CntGlobGlob_G += 1;

            Filename_L := File_LT.Path + '/' + File_LT.Name;
            FileMgt_LC.DeleteClientFile(Filename_L);
        until File_LT.Next() = 0;
        Window_L.Close();
    end;
}

