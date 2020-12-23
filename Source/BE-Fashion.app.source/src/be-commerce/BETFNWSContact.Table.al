/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407568 "BET FN WS Contact"
{
    // [be-commerce]
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'Webshop Contact';
    DrillDownPageID = "BET FN WS Contacts";
    LookupPageID = "BET FN WS Contacts";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series".Code;
        }
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Editable = false;
        }
        field(5; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
            Editable = false;
        }
        field(6; "Contact Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Contact created';
            Editable = false;
        }
        field(7; "Contact Modified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Contact modified';
            Editable = false;
        }
        field(8; "Contact Processing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Processing Date';
            Editable = false;
        }
        field(9; "Import Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Date';
            Editable = false;
        }
        field(10; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(11; "Contact Processing Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Processing Time';
            Editable = false;
        }
        field(12; "Import Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Time';
            Editable = false;
        }
        field(13; "Event No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            Editable = false;
        }
        field(14; Warning; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Warning';
            Editable = false;
        }
        field(15; Skip; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Skip';
        }
        field(16; "Error Notification sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification sent';
        }
        field(17; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
        }
        field(101; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            Editable = false;
            TableRelation = Contact."No.";
        }
        field(107; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Editable = true;
        }
        field(108; "Language Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Language Code';
        }
        field(110; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
        }
        field(111; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
        }
        field(117; "Saluation Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Anredecode';
            TableRelation = Salutation.Code;
        }
        field(120; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(1001; contactNo; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1002; contactname; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1003; contactName2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1004; contactAddress; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1005; contactAddress2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1006; contactCity; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1007; currencyCode; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1008; languageCode; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1009; phoneNo; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1010; iso_contactCountry; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1011; postCode; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1012; contactCounty; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1013; contactEmail; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(1014; firstName; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1015; contactSurname; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1016; contactSalutation; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1017; contactHouseNo; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1018; newsletter; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(1019; CompanyName; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1020; webshopChannel; Text[30])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Has Error", "Contact Created", Skip)
        {
        }
        key(Key3; webshopChannel, contactNo, contactEmail, "Contact Created", "Has Error", Skip)
        {
        }
        key(Key4; "Has Error", "Error Notification sent", Skip, "Webshop Channel Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
    begin
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", "No.");
        WebshopDocumentLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopContact_LT: Record "BET FN WS Contact";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            WebshopSetup_LT.Get();
            WebshopSetup_LT.TestField("Webshop Contact Nos.");
            NoSeriesMgt_LC.InitSeries(WebshopSetup_LT."Webshop Contact Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;

        // alte nicht verarbeitet Version auf Skip setzen
        if (contactNo <> '') or (contactEmail <> '') then begin
            WebshopContact_LT.Reset();
            WebshopContact_LT.LockTable();
            WebshopContact_LT.SetCurrentKey(webshopChannel, contactNo, contactEmail, "Contact Created", "Has Error", Skip);
            WebshopContact_LT.SetRange(webshopChannel, webshopChannel);
            WebshopContact_LT.SetRange(Skip, false);
            WebshopContact_LT.SetRange("Contact Processing Date", 0D);
            if contactNo <> '' then begin
                WebshopContact_LT.SetRange(contactNo, contactNo);
                if WebshopContact_LT.FindSet(true, false) then begin
                    WebshopContact_LT.Skip := true;
                    WebshopContact_LT.Modify();
                end;
            end else
                if contactEmail <> '' then begin
                    WebshopContact_LT.SetRange(contactNo);
                    WebshopContact_LT.SetRange(contactEmail, contactEmail);
                    if WebshopContact_LT.FindSet(true, false) then begin
                        WebshopContact_LT.Skip := true;
                        WebshopContact_LT.Modify();
                    end;
                end;
        end;
    end;
}

