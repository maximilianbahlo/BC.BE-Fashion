/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
table 5232727 "BET FN Shipping Agt Lbl Setup"
{
    // beterna YB 28.08.17 neue Felder ID 600-691 für Post CH angelegt
    // beterna YB 01.09.17 Sumatra PDF Path und Sumatra PDF anlegelegt
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)
    // beterna bsf 01.10.2018 - neue Option "Interface Type"::"DHL Express"

    Caption = 'Shipping Agent Label Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(10; "Print Type PDF"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Print Type PDF';
            OptionCaption = 'Windows Def. Prog.,Acrobat,Ghost Script,Sumatra PDF';
            OptionMembers = "Windows Def. Prog.",Acrobat,"Ghost Script","Sumatra PDF";
        }
        field(11; "Ghost Script Path"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ghost Script Path';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(12; "Sumatra PDF Path"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sumatra PDF Pfad';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(20; "Create Event Jnl. Entries"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Event Jnl. Entries';
        }
        field(21; "Goods Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Goods Description';
        }
        field(30; "Mail for Test Mode"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Mail for Test Mode';
        }
        field(31; "Mail for undeliverable E-Mail"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Mail for undeliverable E-Mail';
        }
        field(32; "Mail Notif. from Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Mail Notif. from Name';
        }
        field(40; "Interface Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Interface Type';
            Description = 'Mögliche Schnittstellenarten';
            OptionCaption = ' ,DHL Intraship,DPD Cloud,UPS,GLS,Core DPD,DHL Versenden,Post CH,DHL Express';
            OptionMembers = " ","DHL Intraship","DPD Cloud",UPS,GLS,"Core DPD","DHL Versenden","Post CH","DHL Express";
        }
        field(50; "Default Phone No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Phone No.';
        }
        field(100; "DHL Archive Request Intras."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Archive Request Intraship';
            Description = 'DHL Intraship';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(101; "DHL Archive Response Intras."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Archive Response Intraship';
            Description = 'DHL Intraship';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(110; "DHL Application ID Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Application ID Intraship';
            Description = 'DHL Intraship';
        }
        field(111; "DHL Application Token Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Application Token Intraship';
            Description = 'DHL Intraship';
        }
        field(120; "DHL Url Intras."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Url Intraship';
            Description = 'DHL Intraship';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(130; "DHL Test Url Intras."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Url Intraship';
            Description = 'DHL Intraship';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(140; "DHL Test Mode Intras."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Mode Intraship';
            Description = 'DHL Intraship';
        }
        field(150; "DHL Developer ID Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Developer ID Intraship';
            Description = 'DHL Intraship';
        }
        field(160; "DHL Dev. Password Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Developer Password Intraship';
            Description = 'DHL Intraship';
        }
        field(170; "DHL Cis User Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis User Intraship';
            Description = 'DHL Intraship';
        }
        field(171; "DHL Cis Signature Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis Signature Intraship';
            Description = 'DHL Intraship';
        }
        field(172; "DHL Cis EKP Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis EKP Intraship';
            Description = 'DHL Intraship';
        }
        field(173; "DHL Cis Partner ID Intras."; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis Partner ID Intraship';
            Description = 'DHL Intraship';
        }
        field(175; "DHL Test Cis User Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis User Intraship';
            Description = 'DHL Intraship';
        }
        field(176; "DHL Test Cis Signature Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis Signature Intraship';
            Description = 'DHL Intraship';
        }
        field(177; "DHL Test Cis EKP Intras."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis EKP Intraship';
            Description = 'DHL Intraship';
        }
        field(178; "DHL Test Cis Partner ID Intras"; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis Partner ID Intraship';
            Description = 'DHL Intraship';
        }
        field(180; "DHL Label Report No. Intras."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'DHL Label Report No. Intraship';
            Description = 'DHL Intraship';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(190; "DHL def. Pack. Weight Intras."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL default Package Weight KG Intraship';
            Description = 'DHL Intraship';
            MinValue = 0;
        }
        field(191; "DHL Label File Type Intras."; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Label File Type Intraship';
            Description = 'DHL Intraship';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL;
        }
        field(200; "UPS Archive Request"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Archive Request';
            Description = 'UPS';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(201; "UPS Archive Response"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Archive Response';
            Description = 'UPS';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(210; "UPS Access License No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Access License Number productive';
            Description = 'UPS';
        }
        field(211; "UPS Test Access License No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Access License No.';
            Description = 'UPS';
        }
        field(220; "UPS Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Url';
            Description = 'UPS';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(230; "UPS Test Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Url';
            Description = 'UPS';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(240; "UPS Test Mode"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Mode';
            Description = 'UPS';
        }
        field(250; "UPS User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS User ID';
            Description = 'UPS';
        }
        field(251; "UPS Shipper No."; Code[6])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Shipper Number';
            Description = 'UPS';
        }
        field(260; "UPS Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Password';
            Description = 'UPS';
        }
        field(270; "UPS Test User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test User ID';
            Description = 'UPS';
        }
        field(271; "UPS Test Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Password';
            Description = 'UPS';
        }
        field(272; "UPS Test Shipper No."; Code[6])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Shipper Number';
            Description = 'UPS';
        }
        field(280; "UPS Label Report No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'UPS Label Report No.';
            Description = 'UPS';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(291; "UPS def. Pack. Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS default Package Weight KG';
            Description = 'UPS';
            MinValue = 0;
        }
        field(292; "UPS Label File Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Label File Type';
            Description = 'UPS';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL;
        }
        field(295; "UPS negotiated Rates"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS negotiated Rates';
            Description = 'UPS';
        }
        field(300; "DPD Cloud Archive Request"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Archive Request';
            Description = 'DPD Cloud';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(301; "DPD Cloud Archive Response"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Archive Response';
            Description = 'DPD Cloud';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(310; "DPD Cloud Partner Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Partner Name';
            Description = 'DPD Cloud';
        }
        field(311; "DPD Cloud Partner Token"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Partner Token';
            Description = 'DPD Cloud';
        }
        field(312; "DPD Cloud Cloud User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Cloud User ID';
            Description = 'DPD Cloud';
        }
        field(313; "DPD Cloud Token"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Cloud Token';
            Description = 'DPD Cloud';
        }
        field(320; "DPD Cloud Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Url';
            Description = 'DPD Cloud';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(330; "DPD Cloud Test Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Test Url';
            Description = 'DPD Cloud';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(340; "DPD Cloud Test Mode"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Test Mode';
            Description = 'DPD Cloud';
        }
        field(350; "DPD Cloud Test Partner Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Test Partner Name';
            Description = 'DPD Cloud';
        }
        field(351; "DPD Cloud Test Partner Token"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Test Partner Token';
            Description = 'DPD Cloud';
        }
        field(352; "DPD Cloud Test Cloud User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Test Cloud User ID';
            Description = 'DPD Cloud';
        }
        field(353; "DPD Cloud Test Cloud Token"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Test Cloud Token';
            Description = 'DPD Cloud';
        }
        field(380; "DPD Cloud Label Report No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'DPD Cloud Label Report No.';
            Description = 'DPD Cloud';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(391; "DPD Cloud def. Pack. Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud default Package Weight KG';
            Description = 'DPD Cloud';
            MinValue = 0;
        }
        field(392; "DPD Cloud Label File Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Cloud Label File Type';
            Description = 'DPD Cloud';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL;
        }
        field(400; "DPD Core Archive Request"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Archive Request';
            Description = 'DPD Core';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(401; "DPD Core Archive Response"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Archive Response';
            Description = 'DPD Core';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(410; "DPD Core Delis. ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Delis. ID';
            Description = 'DPD Core';
        }
        field(411; "DPD Core Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Password';
            Description = 'DPD Core';
        }
        field(412; "DPD Core Token Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Token Date';
            Description = 'DPD Core';
        }
        field(413; "DPD Core Token"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Token';
            Description = 'DPD Core';
        }
        field(414; "DPD Core Cust. No."; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Customer No.';
            Description = 'DPD Core';
        }
        field(415; "DPD Core Parcel Label Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Parcel Label Nos.';
            Description = 'DPD Core';
            TableRelation = "No. Series";
        }
        field(416; "DPD Core own Lbl. Nos."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core own Label Nos.';
            Description = 'DPD Core';
        }
        field(420; "DPD Core Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Url';
            Description = 'DPD Core';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(425; "DPD Core Sending Depot"; Code[4])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Sending Depot';
            Description = 'DPD Core';
        }
        field(430; "DPD Core Test Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Url';
            Description = 'DPD Core';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(440; "DPD Core Test Mode"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Mode';
            Description = 'DPD Core';
        }
        field(450; "DPD Core Test Delis. ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Delis. ID';
            Description = 'DPD Core';
        }
        field(451; "DPD Core Test Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Password';
            Description = 'DPD Core';
        }
        field(452; "DPD Core Test Token Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Token Date';
            Description = 'DPD Core';
        }
        field(453; "DPD Core Test Token"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Token';
            Description = 'DPD Core';
        }
        field(454; "DPD Core Test Cust. No."; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Customer No.';
            Description = 'DPD Core';
        }
        field(456; "DPD Core Test Parcel Lbl. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Parcel Label Nos.';
            Description = 'DPD Core';
            TableRelation = "No. Series";
        }
        field(457; "DPD Core Test own Lbl. Nos."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test own Label Nos.';
            Description = 'DPD Core';
        }
        field(460; "DPD Core Test Sending Depot"; Code[4])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Test Sending Depot';
            Description = 'DPD Core';
        }
        field(480; "DPD Core Label Report No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'DPD Core Label Report No.';
            Description = 'DPD Core';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(491; "DPD Core def. Pack. Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core default Package Weight KG';
            Description = 'DPD Core';
            MinValue = 0;
        }
        field(492; "DPD Core Label File Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Label File Type';
            Description = 'DPD Core';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL;
        }
        field(493; "DPD Core Label Size"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core Label Size';
            Description = 'DPD Core';
            OptionCaption = 'A4,A6,A7';
            OptionMembers = A4,A6,A7;
        }
        field(494; "DPD Core 2D Barcode"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Core 2D Barcode';
            Description = 'DPD Core';
        }
        field(500; "DHL Archive Request Vers."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Archive Request Versenden';
            Description = 'DHL Versenden';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(501; "DHL Archive Response Vers."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Archive Response Versenden';
            Description = 'DHL Versenden';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(510; "DHL Application ID Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Application ID Versenden';
            Description = 'DHL Versenden';
        }
        field(511; "DHL Application Token Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Application Token Versenden';
            Description = 'DHL Versenden';
        }
        field(520; "DHL Url Vers. SOAP"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Url Versenden SOAP';
            Description = 'DHL Versenden';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(521; "DHL Url Vers. REST"; Code[20])
        {

            Caption = 'DHL Url Versenden REST';
            DataClassification = CustomerContent;
            Description = 'DHL Versenden';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(530; "DHL Test Url Vers. SOAP"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Url Versenden SOAP';
            Description = 'DHL Versenden';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(531; "DHL Test Url Vers. REST"; Code[20])
        {

            Caption = 'DHL Test Url Versenden REST';
            DataClassification = CustomerContent;
            Description = 'DHL Versenden';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(540; "DHL Test Mode Vers."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Mode Versenden';
            Description = 'DHL Versenden';
        }
        field(550; "DHL Developer ID Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Developer ID Versenden';
            Description = 'DHL Versenden';
        }
        field(560; "DHL Dev. Password Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Developer Password Versenden';
            Description = 'DHL Versenden';
        }
        field(570; "DHL Cis User Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis User Versenden';
            Description = 'DHL Versenden';
        }
        field(571; "DHL Cis Signature Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis Signature Versenden';
            Description = 'DHL Versenden';
        }
        field(572; "DHL Cis EKP Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Cis EKP Versenden';
            Description = 'DHL Versenden';
        }
        field(575; "DHL Test Cis User Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis User Versenden';
            Description = 'DHL Versenden';
        }
        field(576; "DHL Test Cis Signature Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis Signature Versenden';
            Description = 'DHL Versenden';
        }
        field(577; "DHL Test Cis EKP Vers."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Test Cis EKP Versenden';
            Description = 'DHL Versenden';
        }
        field(580; "DHL Label Report No. Vers."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'DHL Label Report No. Versenden';
            Description = 'DHL Versenden';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(590; "DHL def. Pack. Weight Vers."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL default Package Weight KG Versenden';
            Description = 'DHL Versenden';
            MinValue = 0;
        }
        field(591; "DHL Label File Type Vers."; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Label File Type Versenden';
            Description = 'DHL Versenden';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL;
        }
        field(600; "PCH Archive Request"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Archive Request';
            Description = 'PCH';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(601; "PCH Archive Response"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Archive Response';
            Description = 'PCH';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(610; "PCH Webservice Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Webservice Password';
            Description = 'PCH';
        }
        field(611; "PCH Webservice User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Webservice User ';
            Description = 'PCH';
        }
        field(612; "PCH Webservice License"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Webservice Lizenz';
            Description = 'PCH';
        }
        field(620; "PCH Url"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Url';
            Description = 'PCH';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(640; "PCH Test Mode"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Test Mode';
            Description = 'PCH';
        }
        field(680; "PCH Label Report No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'PCH Label Report No. ';
            Description = 'PCH';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(690; "PCH def. Pack. Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PCH default Package Weight KG ';
            Description = 'PCH';
            MinValue = 0;
        }
        field(691; "PCH Label File Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Label File Type ';
            Description = 'PCH';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL2';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL2;
        }
        field(692; "PCH Label Size"; Option)
        {
            DataClassification = CustomerContent;
            Caption = '<PCH Label Größe>';
            OptionCaption = '200,300,600';
            OptionMembers = "200","300","600";
        }
        field(693; "PCH Label Layout"; Option)
        {
            DataClassification = CustomerContent;
            Description = 'PCH';
            OptionCaption = 'A5,A6,A7';
            OptionMembers = A5,A6,A7;
        }
        field(700; "DHL Archive Request Express"; Code[20])
        {

            Caption = 'DHL Archive Request Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(701; "DHL Archive Response Express"; Code[20])
        {

            Caption = 'DHL Archive Response Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(710; "DHL Username Express"; Text[30])
        {

            Caption = 'DHL Username Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(711; "DHL Password Express"; Text[30])
        {

            Caption = 'DHL Password Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(712; "DHL Account Express"; Text[30])
        {

            Caption = 'DHL Account Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(720; "DHL Url Express"; Code[20])
        {

            Caption = 'DHL Url Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(730; "DHL Test Url Express"; Code[20])
        {

            Caption = 'DHL Test Url Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(740; "DHL Test Mode Express"; Boolean)
        {

            Caption = 'DHL Test Mode Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(750; "DHL Test Username Express"; Text[30])
        {

            Caption = 'DHL Test Username Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(760; "DHL Test Password Express"; Text[30])
        {

            Caption = 'DHL Test Password Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(761; "DHL Test Account Express"; Text[30])
        {

            Caption = 'DHL Test Account Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(770; "DHL Def. Pickup Time Express"; Time)
        {

            Caption = 'Default Pickup Time';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
        }
        field(771; "DHL Def. Pack. Length"; Decimal)
        {

            BlankZero = true;
            Caption = 'DHL Def. Pack. Length (cm)';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            InitValue = 0.5;
            MaxValue = 120;
            MinValue = 0.5;
        }
        field(772; "DHL Def. Pack. Width"; Decimal)
        {

            BlankZero = true;
            Caption = 'DHL Def. Pack. Width (cm)';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            InitValue = 0.5;
            MaxValue = 100;
            MinValue = 0.5;
        }
        field(773; "DHL Def. Pack. Height"; Decimal)
        {

            BlankZero = true;
            Caption = 'DHL Def. Pack. Height (cm)';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            InitValue = 0.5;
            MaxValue = 160;
            MinValue = 0.5;
        }
        field(780; "DHL Label Report No. Express"; Integer)
        {

            BlankZero = true;
            Caption = 'DHL Label Report No. Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            MinValue = 0;
            TableRelation = Object.ID WHERE(Type = CONST(Report));
            ValidateTableRelation = false;
        }
        field(790; "DHL def. Pack. Weight Express"; Decimal)
        {

            Caption = 'DHL default Package Weight KG Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            MinValue = 0;
        }
        field(791; "DHL Label File Type Express"; Option)
        {

            Caption = 'DHL Label File Type Express';
            DataClassification = CustomerContent;
            Description = 'DHL Express';
            OptionCaption = 'PDF,GIF,JPG,PNG,ZPL';
            OptionMembers = PDF,GIF,JPG,PNG,ZPL;
        }
        field(1000; "Attachment Type for Label"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type for Label';
            Description = 'Internal';
            TableRelation = "BET FN Attachment Type".Code;
        }
        field(1001; "Create FN Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create FN Dokument';
            Description = 'Internal';
        }
        field(1002; "Create Link"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Link';
            Description = 'Internal';
        }
        field(1003; "Attachment Type for Exp. Doc."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type for Export Documents';
            Description = 'Internal';
            TableRelation = "BET FN Attachment Type".Code;
        }
        field(1004; "Attachment Type Return Label"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type for Return Label';
            Description = 'Internal';
            TableRelation = "BET FN Attachment Type".Code;
        }
        field(1010; "Archive Request Files"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Archive Request Files';
            Description = 'Internal';
        }
        field(1020; "Archive Reponse Files"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Archive Reponse Files';
            Description = 'Internal';

            trigger OnValidate()
            begin
                if not "Archive Reponse Files" then
                    "Archive Reponse only Errors" := false;
            end;
        }
        field(1021; "Archive Reponse only Errors"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Archive Reponse only Errors';
            Description = 'Internal';

            trigger OnValidate()
            begin
                if "Archive Reponse only Errors" then
                    "Archive Reponse Files" := true;
            end;
        }
        field(66000; "UPS own Auth. Count"; Integer)
        {

            CalcFormula = Count("BET FN Shipping Agt Own Authn" WHERE("Interface Type" = CONST(UPS)));
            Caption = 'UPS own Auth. Count';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

