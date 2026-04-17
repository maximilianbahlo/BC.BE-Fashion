/// <summary>
/// [notification]
/// Modules: 
/// </summary>
table 5232610 "BET FN Notification Tmplt Hdr"
{

    Caption = 'Notification Template Header';
    DrillDownPageId = "BET FN Notification Tmplt View";
    LookupPageId = "BET FN Notification Tmplt View";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Notif Temp Rcpt Assgd" = rd,
                      tabledata "BET FN Notification Tmplt Hdr" = r,
                      tabledata "BET FN Notification Use Setup" = r,
                      tabledata "Comment Line" = rd,
                      tabledata "Email Account" = r,
                      tabledata "Record Link" = ri,
                      tabledata "User Setup" = r;

    fields
    {
        field(10; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(20; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(100; "No. of Receipents"; Integer)
        {

            CalcFormula = count("BET FN Notif Temp Rcpt Assgd" where("Notification Template Code" = field(Code)));
            Caption = 'No. of Receipents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Receipents.';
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
        NotTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
        CommentLine_LT: Record "Comment Line";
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
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        LinkToTxt: Label 'Link to';
        MailWasSentAutomaticallyTxt: Label 'This mail was sent automatically.<br>The legal details are under %1.', Comment = '%1';

    procedure GetThisUrl(RecRef_P: RecordRef; PageNo_P: Integer): Text
    begin
        exit(GetUrl(ClientType::Current, RecRef_P.CurrentCompany(), ObjectType::Page, PageNo_P, RecRef_P));
    end;

    procedure SendNOT(NotificationCode_P: Code[20]; RecRef_P: RecordRef; var AdditionalText_PTT: Record "Comment Line" temporary)
    var
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        NotificationUseSetup_LT: Record "BET FN Notification Use Setup";
        NOTTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
    begin
        if NotificationCode_P = '' then
            exit;
#pragma warning disable PC0013
        NotificationUseSetup_LT.Get(NotificationCode_P); //TODO - check if get with primary key is necessary or setrange find first with field notification template code
#pragma warning restore PC0013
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
                                                        NotificationUseSetup_LT."Typ of Sending"::"Internal not & E-Mail"] then
            CreateNotification(NotificationUseSetup_LT, RecRef_P, AdditionalText_PTT);

        if NotificationUseSetup_LT."Typ of Sending" in [NotificationUseSetup_LT."Typ of Sending"::"E-Mail",
                                                        NotificationUseSetup_LT."Typ of Sending"::"Internal not & E-Mail"] then
            CreateSMTPMail(NotificationUseSetup_LT, RecRef_P, AdditionalText_PTT);
    end;

    procedure CreateNotification(NotificationUseSetup_PT: Record "BET FN Notification Use Setup"; RecRef_P: RecordRef; var AdditionalText_PTT: Record "Comment Line" temporary)
    var
        NOTTempReceipassigned_LT: Record "BET FN Notif Temp Rcpt Assgd";
        CommentLine_LT: Record "Comment Line";
        RecordLink_LT: Record "Record Link";
        UserSetup_LT: Record "User Setup";
        Skip_L: Boolean;
        SenderUserID_L: Code[50];
        ForInformationTxt: Label 'Zur Information: ';
        PleaseProcessTxt: Label 'Please process: ';
        NotificationText_L: Text;
    begin
        //Versender füllen------
        if NotificationUseSetup_PT."Sender User ID" <> '' then
            SenderUserID_L := NotificationUseSetup_PT."Sender User ID"
        else
            SenderUserID_L := BETFNHelpersGeneral.ReturnUserId();

        NOTTempReceipassigned_LT.Reset();
        NOTTempReceipassigned_LT.SetRange("Notification Template Code", NotificationUseSetup_PT."Notification Template Code");
        NOTTempReceipassigned_LT.SetFilter("User ID", '<>%1', '');
        if NOTTempReceipassigned_LT.FindSet(false) then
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
                //if CommentLine_LT.IsEmpty() then
                //  CommentLine_LT.SetRange("Language Code");
                if CommentLine_LT.FindSet(false) then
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
                RecordLink_LT.Description := CopyStr(RecRef_P.Caption(), 1, MaxStrLen(RecordLink_LT.Description));
                SetURL(RecordLink_LT, RecRef_P, NotificationUseSetup_PT."Page No. to Show Rec in NAV");
                RecordLink_LT.Type := RecordLink_LT.Type::Note;
                RecordLink_LT.Created := CurrentDateTime();
                RecordLink_LT."User ID" := SenderUserID_L;
                RecordLink_LT.Company := CopyStr(CompanyName(), 1, MaxStrLen(RecordLink_LT.Company));
                RecordLink_LT.Notify := true;
                RecordLink_LT."To User ID" := NOTTempReceipassigned_LT."User ID";
                SetText(RecordLink_LT, NotificationText_L);
                RecordLink_LT.Insert();

            until NOTTempReceipassigned_LT.Next() = 0;
    end;

    procedure CreateSMTPMail(NotificationUseSetup_PT: Record "BET FN Notification Use Setup"; RecRef_P: RecordRef; var AdditionalText_PTT: Record "Comment Line" temporary)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNNotificationTmpltHdr: Record "BET FN Notification Tmplt Hdr";
        BETFNNotifTempRcptAssgd: Record "BET FN Notif Temp Rcpt Assgd";
        CommentLine_LT: Record "Comment Line";
        EmailAccount: Record "Email Account";
        SenderUserSetup_LT: Record "User Setup";
        UserSetup_LT: Record "User Setup";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        EmailScenario: Codeunit "Email Scenario";
        MailBodyCreated: Boolean;
        SenderUserID_L: Code[50];
        NAVNotificationTxt: Label 'BC Notification: Process %1:, %2, %3', Comment = '%1, %2, %3';
        BCCRecipients: List of [Text];
        CCRecipients: List of [Text];
        Recipients: List of [Text];
        EmailBody: Text;
        Link_L: Text;
        Subject: Text;
    begin
        MailBodyCreated := false;

        //Versender füllen------
        if NotificationUseSetup_PT."Sender User ID" <> '' then
            SenderUserID_L := NotificationUseSetup_PT."Sender User ID"
        else
            SenderUserID_L := BETFNHelpersGeneral.ReturnUserId();
        SenderUserSetup_LT.Get(SenderUserID_L);
        SenderUserSetup_LT.TestField("E-Mail");

        BETFNNotificationTmpltHdr.Get(NotificationUseSetup_PT."Notification Template Code");

        // Create Body
        BETFNNotifTempRcptAssgd.Reset();
        BETFNNotifTempRcptAssgd.SetRange("Notification Template Code", NotificationUseSetup_PT."Notification Template Code");
        BETFNNotifTempRcptAssgd.SetFilter("User ID", '<>%1', '');

        if BETFNNotifTempRcptAssgd.FindSet() then begin
            if not MailBodyCreated then begin
                CommentLine_LT.Reset();
                // CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::Notification); #todo table name musste für AL entfernt werden. Wäre per enum möglich, wenn Modul noch benötigt.
                CommentLine_LT.SetRange("No.", NotificationUseSetup_PT."Notification Template Code");
                if CommentLine_LT.FindSet() then
                    repeat
                        EmailBody := EmailBody + CommentLine_LT.Comment;
                    until CommentLine_LT.Next() = 0;

                OnBeforeAddAdditionalInformations(RecRef_P, AdditionalText_PTT, NotificationUseSetup_PT."Notification Template Code");

                AdditionalText_PTT.Reset();
                if AdditionalText_PTT.FindSet() then begin
                    EmailBody := EmailBody + '<br>';
                    repeat
                        EmailBody := EmailBody + '<br>';
                        EmailBody := EmailBody + AdditionalText_PTT.Comment;
                    until AdditionalText_PTT.Next() = 0;
                end;

                OnAfterAddAdditionalInformations(RecRef_P, EmailBody, NotificationUseSetup_PT."Notification Template Code");

                Link_L := GetThisUrl(RecRef_P, NotificationUseSetup_PT."Page No. to Show Rec in NAV");
                EmailBody := EmailBody + '<br><br><a href="' + Link_L + '">' + LinkToTxt + ' ' + RecRef_P.Caption() + '</a>';
                EmailBody := EmailBody + '<br>' + Link_L;
                BETFNFashionSetup.Get();
                EmailBody := EmailBody + '<br><br>' + StrSubstNo(MailWasSentAutomaticallyTxt, BETFNFashionSetup."Noti.LinkAddress Legal Details");

                MailBodyCreated := true;
            end;

            repeat
                if UserSetup_LT.Get(BETFNNotifTempRcptAssgd."User ID") then
                    if UserSetup_LT."E-Mail" <> '' then
                        case BETFNNotifTempRcptAssgd."Receiver Type" of
                            BETFNNotifTempRcptAssgd."Receiver Type"::"Action necessary":
                                Recipients.Add(UserSetup_LT."E-Mail");
                            BETFNNotifTempRcptAssgd."Receiver Type"::Information:
                                CCRecipients.Add(UserSetup_LT."E-Mail");
                        end;
            until BETFNNotifTempRcptAssgd.Next() = 0;

            // Description
            NotificationUseSetup_PT.CalcFields("Notification Template Desc.");
            if NotificationUseSetup_PT."Type of Use" = NotificationUseSetup_PT."Type of Use"::" " then
                Subject := StrSubstNo(NAVNotificationTxt, BETFNNotificationTmpltHdr.Description, NotificationUseSetup_PT.Code, NotificationUseSetup_PT."Notification Template Desc.")
            else
                Subject := StrSubstNo(NAVNotificationTxt, Format(NotificationUseSetup_PT."Type of Use"), NotificationUseSetup_PT.Code, NotificationUseSetup_PT."Notification Template Desc.");

            // Send E-Mail
            if MailBodyCreated and ((Recipients.Count() > 0) or (CCRecipients.Count() > 0)) then begin
                EmailMessage.Create(Recipients, Subject, EmailBody, true, CCRecipients, BCCRecipients);
                EmailScenario.GetEmailAccount(Enum::"Email Scenario"::Notification, EmailAccount);
                Email.Send(EmailMessage, EmailAccount."Account Id", EmailAccount.Connector)
            end;
        end;
    end;

    local procedure SetURL(var RecordLink_PT: Record "Record Link"; RecRef_P: RecordRef; PageNo_P: Integer)
    var
        Link: Text[2048];
    begin
        Link := CopyStr(GetThisUrl(RecRef_P, PageNo_P), 1, MaxStrLen(Link));
        RecordLink_PT.URL1 := CopyStr(Link, 1, 2048);
    end;

    local procedure SetText(var RecordLink: Record "Record Link"; NotificationText_P: Text)
    var
        RecordLinkManagement: Codeunit "Record Link Management";
        c1: Byte;
        lf: Text;
        s: Text;
    begin
        // analog codeunit 454 "Job Queue - Send Notification"
        c1 := 13;
        lf[1] := c1;

        s := NotificationText_P;
        RecordLinkManagement.WriteNote(RecordLink, s);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddAdditionalInformations(RecordRef: RecordRef; var TempCommentLine: Record "Comment Line" temporary; NotificationTemplateCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAddAdditionalInformations(RecordRef: RecordRef; var EmailBody: Text; NotificationTemplateCode: Code[10])
    begin
    end;
}

