/// <summary>
/// [notification]
/// Modules: 
/// </summary>
table 5232610 "BET FN Notification Tmplt Hdr"
{
    // BEDAV SF 11.09.15 Betreff spezifizieren
    // beterna CLI 22.10.2018 - #1138: Prüfung auf NotificationCode in Fkt. "SendNOT" ergänzt
    // beterna CLI 18.03.2019 - Code-Isolierung: lokale Variable in Fkt. "CreateSMTPMail" angelegt, Code angepasst
    // beterna KWE 25.03.2019 - Code-Isolierung: SetText() .NET gekapselt, HtmlEncode() entfernt
    // beterna CLI 17.05.19 keine Änderung

    Caption = 'Notification Template Header';
    DrillDownPageID = "BET FN Notification Tmplt View";
    LookupPageID = "BET FN Notification Tmplt View";

    fields
    {
        field(10; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(20; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(100; "No. of Receipents"; Integer)
        {

            CalcFormula = Count("BET FN Notif Temp Rcpt Assgd" WHERE("Notification Template Code" = FIELD(Code)));
            Caption = 'No. of Receipents';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CommentLine_LT: Record "Comment Line";
        NotTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
    begin
        CommentLine_LT.Reset();
        // CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::"19");
        CommentLine_LT.SetRange("No.", Code);
        if not CommentLine_LT.IsEmpty() then
            CommentLine_LT.DeleteAll();

        NotTempReceipassigned_LT.Reset();
        NotTempReceipassigned_LT.SetRange("Notification Template Code", Code);
        if not NotTempReceipassigned_LT.IsEmpty() then
            NotTempReceipassigned_LT.DeleteAll();
    end;

    var
        LinkToTxt: Label 'Link to';
        MailWasSentAutomaticallyTxt: Label 'This mail was sent automatically.<br>The legal details are under %1.', Comment = '%1';

    [Scope('OnPrem')]
    procedure GetThisUrl(RecRef_P: RecordRef; PageNo_P: Integer): Text
    var
        ActiveSession_LT: Record "Active Session";
        ServerInstance_LT: Record "Server Instance";
    begin
        ActiveSession_LT.Get(ServiceInstanceId(), SessionId());
        ServerInstance_LT.Get(ServiceInstanceId());
        exit('dynamicsnav://' + ActiveSession_LT."Server Computer Name" + ':' + Format(ServerInstance_LT."Server Port") + '/' + ActiveSession_LT."Server Instance Name" + '/' +
             CompanyName() + '/runpage?page=' + Format(PageNo_P) + '&bookmark=' + Format(RecRef_P.RecordId(), 0, 10) + '&mode=view');
    end;

    [Scope('OnPrem')]
    procedure SendNOT(NotificationCode_P: Code[20]; RecRef_P: RecordRef; var AdditionalText_PTT: Record "Comment Line" temporary)
    var
        NotificationUseSetup_LT: Record "BET FN Notification Use Setup";
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        NOTTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
    begin
        // beterna CLI 22.10.2018...
        if NotificationCode_P = '' then
            exit;
        // ...beterna CLI 22.10.2018
        NotificationUseSetup_LT.Get(NotificationCode_P);
        if not NotificationUseSetup_LT.Active then
            exit;

        if not NotificationTemplateHeader_LT.Get(NotificationUseSetup_LT."Notification Template Code") then
            exit;

        NOTTempReceipassigned_LT.Reset();
        NOTTempReceipassigned_LT.SetRange("Notification Template Code", NotificationTemplateHeader_LT.Code);
        if NOTTempReceipassigned_LT.IsEmpty() then
            exit;

        NotificationUseSetup_LT.TestField("Page No. to Show Rec in NAV");

        if NotificationUseSetup_LT."Typ of Sending" in [NotificationUseSetup_LT."Typ of Sending"::"Internal NOT",
                                                        NotificationUseSetup_LT."Typ of Sending"::"Internal NOT & E-Mail"] then
            CreateNotification(NotificationUseSetup_LT, RecRef_P, AdditionalText_PTT);

        if NotificationUseSetup_LT."Typ of Sending" in [NotificationUseSetup_LT."Typ of Sending"::"E-Mail",
                                                        NotificationUseSetup_LT."Typ of Sending"::"Internal NOT & E-Mail"] then
            CreateSMTPMail(NotificationUseSetup_LT, RecRef_P, AdditionalText_PTT);
    end;

    [Scope('OnPrem')]
    procedure CreateNotification(NotificationUseSetup_PT: Record "BET FN Notification Use Setup"; RecRef_P: RecordRef; var AdditionalText_PTT: Record "Comment Line" temporary)
    var
        RecordLink_LT: Record "Record Link";
        NOTTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
        CommentLine_LT: Record "Comment Line";
        UserSetup_LT: Record "User Setup";
        SenderUserID_L: Code[50];
        NotificationText_L: Text;
        Skip_L: Boolean;
        PleaseProcessTxt: Label 'Please process: ';
        ForInformationTxt: Label 'Zur Information: ';
    begin
        //Versender füllen------
        if NotificationUseSetup_PT."Sender User ID" <> '' then
            SenderUserID_L := NotificationUseSetup_PT."Sender User ID"
        else
            SenderUserID_L := UserId();

        NOTTempReceipassigned_LT.Reset();
        NOTTempReceipassigned_LT.SetRange("Notification Template Code", NotificationUseSetup_PT."Notification Template Code");
        NOTTempReceipassigned_LT.SetFilter("User ID", '<>%1', '');
        if NOTTempReceipassigned_LT.FindSet(false, false) then
            repeat
                UserSetup_LT.Get(NOTTempReceipassigned_LT."User ID");

                //Benachrichtigungstext füllen------
                Clear(NotificationText_L);
                case NOTTempReceipassigned_LT."Receiver Type" of
                    NOTTempReceipassigned_LT."Receiver Type"::"Action necessary":
                        NotificationText_L := PleaseProcessTxt;
                    NOTTempReceipassigned_LT."Receiver Type"::Information:
                        NotificationText_L := ForInformationTxt;
                end;

                Skip_L := false;
                CommentLine_LT.Reset();
                // CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::Notification); #todo table name musste für AL entfernt werden. Wäre per enum möglich, wenn Modul noch benötigt.

                CommentLine_LT.SetRange("No.", NotificationUseSetup_PT."Notification Template Code");
                //CommentLine_LT.SetRange("Language Code",UserSetup_LT."Language Code");
                //IF CommentLine_LT.IsEmpty() THEN
                //  CommentLine_LT.SetRange("Language Code");
                if CommentLine_LT.FindSet(false, false) then
                    repeat
                        if StrLen(NotificationText_L) + StrLen(CommentLine_LT.Comment) <= MaxStrLen(NotificationText_L) then
                            NotificationText_L := NotificationText_L + CommentLine_LT.Comment
                        else
                            NotificationText_L := NotificationText_L + CopyStr(CommentLine_LT.Comment, 1, MaxStrLen(NotificationText_L) - StrLen(NotificationText_L));
                        Skip_L := StrLen(NotificationText_L) = MaxStrLen(NotificationText_L);
                    until (CommentLine_LT.Next() = 0) or Skip_L;

                if not Skip_L then begin
                    AdditionalText_PTT.Reset();
                    if AdditionalText_PTT.FindSet() then begin
                        NotificationText_L := NotificationText_L + ' ';
                        repeat
                            if StrLen(NotificationText_L) + StrLen(AdditionalText_PTT.Comment) <= MaxStrLen(NotificationText_L) then
                                NotificationText_L := NotificationText_L + AdditionalText_PTT.Comment
                            else
                                NotificationText_L := NotificationText_L +
                                                      CopyStr(AdditionalText_PTT.Comment, 1, MaxStrLen(NotificationText_L) - StrLen(NotificationText_L));
                            Skip_L := StrLen(NotificationText_L) = MaxStrLen(NotificationText_L);
                        until (AdditionalText_PTT.Next() = 0) or Skip_L;
                    end;
                end;

                //Benachrichtigung anlegen------
                Clear(RecordLink_LT);
                RecordLink_LT.Init();
                RecordLink_LT."Link ID" := 0;
                RecordLink_LT."Record ID" := RecRef_P.RecordId();
                RecordLink_LT.Description := RecRef_P.Caption();
                SetURL(RecordLink_LT, RecRef_P, NotificationUseSetup_PT."Page No. to Show Rec in NAV");
                RecordLink_LT.Type := RecordLink_LT.Type::Note;
                RecordLink_LT.Created := CurrentDateTime();
                RecordLink_LT."User ID" := SenderUserID_L;
                RecordLink_LT.Company := CompanyName();
                RecordLink_LT.Notify := true;
                RecordLink_LT."To User ID" := NOTTempReceipassigned_LT."User ID";
                SetText(RecordLink_LT, NotificationText_L);
                RecordLink_LT.Insert();

            until NOTTempReceipassigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateSMTPMail(NotificationUseSetup_PT: Record "BET FN Notification Use Setup"; RecRef_P: RecordRef; var AdditionalText_PTT: Record "Comment Line" temporary)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        NOTTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
        CommentLine_LT: Record "Comment Line";
        EmailAccount: Record "Email Account";
        SenderUserSetup_LT: Record "User Setup";
        UserSetup_LT: Record "User Setup";
        DocumentMailingFunctions_LC: Codeunit "BET FN Document Mailing Funcs";
        Email: Codeunit Email;
        EmailFeature: Codeunit "Email Feature";
        EmailMessage: Codeunit "Email Message";
        EmailScenario: Codeunit "Email Scenario";
        SMTPMail_LC: Codeunit "SMTP Mail";
        MailBodyCreated: Boolean;
        SenderUserID_L: Code[50];
        NAVNotificationTxt: Label 'BC Notification: Process %1:, %2, %3', Comment = '%1, %2, %3';
        Recipients: List of [Text];
        Recipients_LL: List of [Text];
        EmailBody: Text;
        Link_L: Text;
        SendResult_L: Text;
        Subject: Text;
    begin
        MailBodyCreated := false;

        //Versender füllen------
        if NotificationUseSetup_PT."Sender User ID" <> '' then
            SenderUserID_L := NotificationUseSetup_PT."Sender User ID"
        else
            SenderUserID_L := UserId();
        SenderUserSetup_LT.Get(SenderUserID_L);
        SenderUserSetup_LT.TestField("E-Mail");

        NotificationTemplateHeader_LT.Get(NotificationUseSetup_PT."Notification Template Code");

        // Create Body
        NOTTempReceipassigned_LT.Reset();
        NOTTempReceipassigned_LT.SetRange("Notification Template Code", NotificationUseSetup_PT."Notification Template Code");
        NOTTempReceipassigned_LT.SetFilter("User ID", '<>%1', '');
        if NOTTempReceipassigned_LT.FindSet(false, false) then
            repeat
                UserSetup_LT.Get(NOTTempReceipassigned_LT."User ID");
                Clear(Recipients_LL);
                Recipients_LL.Add(UserSetup_LT."E-Mail");
                if UserSetup_LT."E-Mail" <> '' then
                    if not MailBodyCreated then begin

                        CommentLine_LT.Reset();
                        // CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::Notification); #todo table name musste für AL entfernt werden. Wäre per enum möglich, wenn Modul noch benötigt.
                        CommentLine_LT.SetRange("No.", NotificationUseSetup_PT."Notification Template Code");
                        if CommentLine_LT.FindSet(false, false) then
                            repeat
                                EmailBody := EmailBody + CommentLine_LT.Comment;
                            until CommentLine_LT.Next() = 0;

                        AdditionalText_PTT.Reset();
                        if AdditionalText_PTT.FindSet() then begin
                            EmailBody := EmailBody + '<br>';
                            repeat
                                EmailBody := EmailBody + '<br>';
                                EmailBody := EmailBody + AdditionalText_PTT.Comment;
                            until AdditionalText_PTT.Next() = 0;
                        end;

                        Link_L := GetThisUrl(RecRef_P, NotificationUseSetup_PT."Page No. to Show Rec in NAV");
                        EmailBody := EmailBody + '<br><br><a href="' + Link_L + '">' + LinkToTxt + ' ' + RecRef_P.Caption() + '</a>';
                        EmailBody := EmailBody + '<br>' + Link_L;
                        FashionSetup_LT.Get();
                        EmailBody := EmailBody + '<br><br>' + StrSubstNo(MailWasSentAutomaticallyTxt, FashionSetup_LT."Noti.LinkAddress Legal Details");

                        MailBodyCreated := true;
                    end else begin
                        Recipients.Add(UserSetup_LT."E-Mail");
                        // OBSOLETE: EmailMessage.Create kann kein CC
                        // case NOTTempReceipassigned_LT."Receiver Type" of
                        //     NOTTempReceipassigned_LT."Receiver Type"::"Action necessary":
                        //         SMTPMail_LC.AddRecipients(Recipients);
                        //     NOTTempReceipassigned_LT."Receiver Type"::Information:
                        //         SMTPMail_LC.AddCC(Recipients);
                        // end;
                    end;
            until NOTTempReceipassigned_LT.Next() = 0;

        // Description
        NotificationUseSetup_PT.CalcFields("Notification Template Desc.");
        if NotificationUseSetup_PT."Type of Use" = NotificationUseSetup_PT."Type of Use"::" " then
            Subject := StrSubstNo(NAVNotificationTxt, NotificationTemplateHeader_LT.Description, NotificationUseSetup_PT.Code, NotificationUseSetup_PT."Notification Template Desc.")
        else
            Subject := StrSubstNo(NAVNotificationTxt, Format(NotificationUseSetup_PT."Type of Use"), NotificationUseSetup_PT.Code, NotificationUseSetup_PT."Notification Template Desc.");

        // Send E-Mail
        if MailBodyCreated then begin
            if EmailFeature.IsEnabled() then begin
                EmailMessage.Create(Recipients, Subject, EmailBody, true);
                EmailScenario.GetEmailAccount(Enum::"Email Scenario"::Notification, EmailAccount);
                Email.Send(EmailMessage, EmailAccount."Account Id", EmailAccount.Connector)
            end else begin
                // OBSOLETE 
                SMTPMail_LC.CreateMessage(SenderUserSetup_LT."E-Mail",
                                          SenderUserSetup_LT."E-Mail",
                                          Recipients_LL,
                                          Subject,
                                          '');

                if not SMTPMail_LC.Send() then
                    if GuiAllowed() then begin
                        SendResult_L := SMTPMail_LC.GetLastSendMailErrorText();
                        if SendResult_L <> '' then
                            Message(SendResult_L);
                    end;
            end;
        end;
    end;

    local procedure SetURL(var RecordLink_PT: Record "Record Link"; RecRef_P: RecordRef; PageNo_P: Integer)
    var
        Link: Text[1000];
    begin
        Link := GetThisUrl(RecRef_P, PageNo_P);
        RecordLink_PT.URL1 := CopyStr(Link, 1, 2048);
    end;

    local procedure SetText(var RecordLink: Record "Record Link"; NotificationText_P: Text)
    var
        DotNet_Encoding_LC: Codeunit "BET FN DotNet Encoding FN";
        DotNet_Array_LC: Codeunit DotNet_Array;
        OStr: OutStream;
        s: Text;
        lf: Text;
        Text_L: Text;
        c1: Char;
        c2: Char;
        x: Integer;
        y: Integer;
        i: Integer;
    begin
        c1 := 13;
        lf[1] := c1;


        //!!  IF Status = Status::Error THEN
        //!!    s := StrSubstNo(ErrorText1,Description) + lf + ErrorText2 + ' ' + GetErrorMessage
        //!!  ELSE
        //!!    s := StrSubstNo(Text001,Description);
        s := NotificationText_P;

        DotNet_Encoding_LC.UTF8();
        DotNet_Encoding_LC.GetBytes(s, DotNet_Array_LC);

        RecordLink.Note.CreateOutStream(OStr);
        x := DotNet_Array_LC.Length() div 128;
        if x > 1 then
            y := DotNet_Array_LC.Length() - 128 * (x - 1)
        else
            y := DotNet_Array_LC.Length();
        c1 := y;
        OStr.Write(c1);
        if x > 0 then begin
            c2 := x;
            OStr.Write(c2);
        end;
        for i := 0 to DotNet_Array_LC.Length() - 1 do begin
            Text_L := DotNet_Array_LC.GetValueAsText(i);
            OStr.Write(Text_L);
        end;
    end;
}

