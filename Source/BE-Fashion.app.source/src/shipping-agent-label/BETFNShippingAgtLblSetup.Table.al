/// <summary>
/// [shipping-agent-label]
/// </summary>
table 5232727 "BET FN Shipping Agt Lbl Setup"
{
    // beterna YB 28.08.17 neue Felder ID 600-691 für Post CH angelegt
    // beterna YB 01.09.17 Sumatra PDF Path und Sumatra PDF anlegelegt
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)
    // beterna bsf 01.10.2018 - neue Option "Interface Type"::"DHL Express"

    Caption = 'Shipping Agent Label Setup';
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(10; "Print Type PDF"; Enum "BET FN Shpg Agt Lbl PrtTyp PDF")
        {
            Caption = 'Print Type PDF';
        }
        field(11; "Ghostscript Path"; Code[20])
        {
            Caption = 'Ghostscript Path';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(12; "Sumatra PDF Path"; Code[20])
        {
            Caption = 'Sumatra PDF Path';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(20; "Create Event Jnl. Entries"; Boolean)
        {
            Caption = 'Create Event Jnl. Entries';
        }
        field(21; "Goods Description"; Text[30])
        {
            Caption = 'Goods Description';
        }
        field(30; "Mail for Test Mode"; Text[80])
        {
            Caption = 'Mail for Test Mode';
        }
        field(31; "Mail for undeliverable Email"; Text[80])
        {
            Caption = 'Mail for undeliverable Email';
        }
        field(32; "Mail Notif. from Name"; Text[30])
        {
            Caption = 'Mail Notification from Name';
        }
        field(40; "Interface Type"; Enum "BET FN Shipping Agent")
        {
            Caption = 'Interface Type';
        }
        field(50; "Default Phone No."; Text[30])
        {
            Caption = 'Default Phone No.';
        }
        #region DHL Intraship
        field(100; "DHL Intraship Archive Request"; Code[20])
        {
            Caption = 'DHL Intraship Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(101; "DHL Intraship Archive Response"; Code[20])
        {
            Caption = 'DHL Intraship Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(110; "DHL Intraship Application ID"; Text[30])
        {
            Caption = 'DHL Intraship Application ID';
        }
        field(111; "DHL Intras. Application Token"; Text[30])
        {
            Caption = 'DHL Intraship Application Token';
        }
        field(120; "DHL Intraship Url"; Code[20])
        {
            Caption = 'DHL Intraship Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(130; "DHL Intraship Test Url"; Code[20])
        {
            Caption = 'DHL Intraship Test Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(140; "DHL Intraship Test Mode"; Boolean)
        {
            Caption = 'DHL Intraship Test Mode';
        }
        field(150; "DHL Intraship Developer ID"; Text[30])
        {
            Caption = 'DHL Intraship Developer ID';
        }
        field(160; "DHL Intraship Dev. Password"; Text[30])
        {
            Caption = 'DHL Intraship Developer Password';
        }
        field(170; "DHL Intraship Cis User"; Text[30])
        {
            Caption = 'DHL Intraship Cis User';
        }
        field(171; "DHL Intraship Cis Signature"; Text[30])
        {
            Caption = 'DHL Intraship Cis Signature';
        }
        field(172; "DHL Intraship Cis EKP"; Text[30])
        {
            Caption = 'DHL Intraship Cis EKP';
        }
        field(173; "DHL Intraship Cis Partner ID"; Text[10])
        {
            Caption = 'DHL Intraship Cis Partner ID';
        }
        field(175; "DHL Intraship Test Cis User"; Text[30])
        {
            Caption = 'DHL Intraship Test Cis User';
        }
        field(176; "DHL Intras. Test Cis Signature"; Text[30])
        {
            Caption = 'DHL Intraship Test Cis Signature';
        }
        field(177; "DHL Intraship Test Cis EKP"; Text[30])
        {
            Caption = 'DHL Intraship Test Cis EKP';
        }
        field(178; "DHL Intra. Test Cis Partner ID"; Text[10])
        {
            Caption = 'DHL Intraship Test Cis Partner ID';
        }
        field(180; "DHL Intraship Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'DHL Intraship Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(190; "DHL Intras. Def. Pack. Weight"; Decimal)
        {
            Caption = 'DHL Intraship Default Package Weight (kg)';
            MinValue = 0;
        }
        field(191; "DHL Intraship Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'DHL Intraship Label File Type';
        }
        #endregion
        #region UPS
        field(200; "UPS Archive Request"; Code[20])
        {
            Caption = 'UPS Archive Request';
            Description = 'UPS';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(201; "UPS Archive Response"; Code[20])
        {
            Caption = 'UPS Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(210; "UPS Access License No."; Text[30])
        {
            Caption = 'UPS Access License Number productive';
        }
        field(211; "UPS Test Access License No."; Text[30])
        {
            Caption = 'UPS Test Access License No.';
        }
        field(220; "UPS Url"; Code[20])
        {
            Caption = 'UPS Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(230; "UPS Test Url"; Code[20])
        {
            Caption = 'UPS Test Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(240; "UPS Test Mode"; Boolean)
        {
            Caption = 'UPS Test Mode';
        }
        field(250; "UPS User ID"; Text[30])
        {
            Caption = 'UPS User ID';
        }
        field(251; "UPS Shipper No."; Code[6])
        {
            Caption = 'UPS Shipper Number';
        }
        field(260; "UPS Password"; Text[30])
        {
            Caption = 'UPS Password';
        }
        field(270; "UPS Test User ID"; Text[30])
        {
            Caption = 'UPS Test User ID';
        }
        field(271; "UPS Test Password"; Text[30])
        {
            Caption = 'UPS Test Password';
        }
        field(272; "UPS Test Shipper No."; Code[6])
        {
            Caption = 'UPS Test Shipper Number';
        }
        field(280; "UPS Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'UPS Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(291; "UPS Def. Pack. Weight"; Decimal)
        {
            Caption = 'UPS Default Package Weight (kg)';
            MinValue = 0;
        }
        field(292; "UPS Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'UPS Label File Type';
        }
        field(295; "UPS negotiated Rates"; Boolean)
        {
            Caption = 'UPS Negotiated Rates';
        }
        #endregion
        #region DPD Cloud
        field(300; "DPD Cloud Archive Request"; Code[20])
        {
            Caption = 'DPD Cloud Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(301; "DPD Cloud Archive Response"; Code[20])
        {
            Caption = 'DPD Cloud Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(310; "DPD Cloud Partner Name"; Text[30])
        {
            Caption = 'DPD Cloud Partner Name';
        }
        field(311; "DPD Cloud Partner Token"; Text[30])
        {
            Caption = 'DPD Cloud Partner Token';
        }
        field(312; "DPD Cloud Cloud User ID"; Text[30])
        {
            Caption = 'DPD Cloud Cloud User ID';
        }
        field(313; "DPD Cloud Token"; Text[30])
        {
            Caption = 'DPD Cloud Cloud Token';
        }
        field(320; "DPD Cloud Url"; Code[20])
        {
            Caption = 'DPD Cloud Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(330; "DPD Cloud Test Url"; Code[20])
        {
            Caption = 'DPD Cloud Test Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(340; "DPD Cloud Test Mode"; Boolean)
        {
            Caption = 'DPD Cloud Test Mode';
        }
        field(350; "DPD Cloud Test Partner Name"; Text[30])
        {
            Caption = 'DPD Cloud Test Partner Name';
        }
        field(351; "DPD Cloud Test Partner Token"; Text[30])
        {
            Caption = 'DPD Cloud Test Partner Token';
        }
        field(352; "DPD Cloud Test Cloud User ID"; Text[30])
        {
            Caption = 'DPD Cloud Test Cloud User ID';
        }
        field(353; "DPD Cloud Test Cloud Token"; Text[30])
        {
            Caption = 'DPD Cloud Test Cloud Token';
        }
        field(380; "DPD Cloud Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'DPD Cloud Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(391; "DPD Cloud Def. Pack. Weight"; Decimal)
        {
            Caption = 'DPD Cloud Default Package Weight (kg)';
            MinValue = 0;
        }
        field(392; "DPD Cloud Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'DPD Cloud Label File Type';
        }
        #endregion
        #region DPD Core
        field(400; "DPD Core Archive Request"; Code[20])
        {
            Caption = 'DPD Core Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(401; "DPD Core Archive Response"; Code[20])
        {
            Caption = 'DPD Core Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(410; "DPD Core Delis. ID"; Text[30])
        {
            Caption = 'DPD Core Delis. ID';
        }
        field(411; "DPD Core Password"; Text[30])
        {
            Caption = 'DPD Core Password';
        }
        field(412; "DPD Core Token Date"; Date)
        {
            Caption = 'DPD Core Token Date';
        }
        field(413; "DPD Core Token"; Text[50])
        {
            Caption = 'DPD Core Token';
        }
        field(414; "DPD Core Cust. No."; Text[17])
        {
            Caption = 'DPD Core Customer No.';
        }
        field(415; "DPD Core Parcel Label Nos."; Code[20])
        {
            Caption = 'DPD Core Parcel Label Nos.';
            TableRelation = "No. Series";
        }
        field(416; "DPD Core own Lbl. Nos."; Boolean)
        {
            Caption = 'DPD Core Own Label Nos.';
        }
        field(420; "DPD Core Url"; Code[20])
        {
            Caption = 'DPD Core Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(425; "DPD Core Sending Depot"; Code[4])
        {
            Caption = 'DPD Core Sending Depot';
        }
        field(430; "DPD Core Test Url"; Code[20])
        {
            Caption = 'DPD Core Test Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(440; "DPD Core Test Mode"; Boolean)
        {
            Caption = 'DPD Core Test Mode';
        }
        field(450; "DPD Core Test Delis. ID"; Text[30])
        {
            Caption = 'DPD Core Test Delis. ID';
        }
        field(451; "DPD Core Test Password"; Text[30])
        {
            Caption = 'DPD Core Test Password';
        }
        field(452; "DPD Core Test Token Date"; Date)
        {
            Caption = 'DPD Core Test Token Date';
        }
        field(453; "DPD Core Test Token"; Text[50])
        {
            Caption = 'DPD Core Test Token';
        }
        field(454; "DPD Core Test Cust. No."; Text[17])
        {
            Caption = 'DPD Core Test Customer No.';
        }
        field(456; "DPD Core Test Parcel Lbl. Nos."; Code[20])
        {
            Caption = 'DPD Core Test Parcel Label Nos.';
            TableRelation = "No. Series";
        }
        field(457; "DPD Core Test own Lbl. Nos."; Boolean)
        {
            Caption = 'DPD Core Test Own Label Nos.';
        }
        field(460; "DPD Core Test Sending Depot"; Code[4])
        {
            Caption = 'DPD Core Test Sending Depot';
        }
        field(480; "DPD Core Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'DPD Core Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(491; "DPD Core Def. Pack. Weight"; Decimal)
        {
            Caption = 'DPD Core Default Package Weight (kg)';
            MinValue = 0;
        }
        field(492; "DPD Core Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'DPD Core Label File Type';
        }
        field(493; "DPD Core Label Size"; Option)
        {
            Caption = 'DPD Core Label Size';
            OptionCaption = 'A4,A6,A7';
            OptionMembers = A4,A6,A7;
        }
        field(494; "DPD Core 2D Barcode"; Boolean)
        {
            Caption = 'DPD Core 2D Barcode';
        }
        #endregion
        #region DHL Versenden
        field(500; "DHL Shipping Archive Request"; Code[20])
        {
            Caption = 'DHL Shipping Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(501; "DHL Shipping Archive Response"; Code[20])
        {
            Caption = 'DHL Shipping Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(510; "DHL Shipping Application ID"; Text[30])
        {
            Caption = 'DHL Shipping Application ID';
        }
        field(511; "DHL Shipping Application Token"; Text[30])
        {
            Caption = 'DHL Shipping Application Token';
        }
        field(520; "DHL Shipping Url SOAP"; Code[20])
        {
            Caption = 'DHL Shipping Url SOAP';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(521; "DHL Shipping Url REST"; Code[20])
        {
            Caption = 'DHL Shipping Url REST';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(530; "DHL Shipping Test Url SOAP"; Code[20])
        {
            Caption = 'DHL Shipping Test Url SOAP';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(531; "DHL Shipping Test Url REST"; Code[20])
        {
            Caption = 'DHL Shipping Test Url REST';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(540; "DHL Shipping Test Mode"; Boolean)
        {
            Caption = 'DHL Shipping Test Mode';
        }
        field(550; "DHL Shipping Developer ID"; Text[30])
        {
            Caption = 'DHL Shipping Developer ID';
        }
        field(560; "DHL Shipping Dev. Password"; Text[30])
        {
            Caption = 'DHL Shipping Developer Password';
        }
        field(570; "DHL Shipping Cis User"; Text[30])
        {
            Caption = 'DHL Shipping Cis User';
        }
        field(571; "DHL Shipping Cis Signature"; Text[30])
        {
            Caption = 'DHL Shipping Cis Signature';
        }
        field(572; "DHL Shipping Cis EKP"; Text[30])
        {
            Caption = 'DHL Shipping Cis EKP';
        }
        field(575; "DHL Shipping Test Cis User"; Text[30])
        {
            Caption = 'DHL Shipping Test Cis User';
        }
        field(576; "DHL Shpg. Test Cis Signature"; Text[30])
        {
            Caption = 'DHL Shipping Test Cis Signature';
        }
        field(577; "DHL Shipping Test Cis EKP"; Text[30])
        {
            Caption = 'DHL Shipping Test Cis EKP';
        }
        field(580; "DHL Shipping Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'DHL Shipping Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(590; "DHL Shipping Def. Pack. Weight"; Decimal)
        {
            Caption = 'DHL Shipping Default Package Weight (kg)';
            MinValue = 0;
        }
        field(591; "DHL Shipping Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'DHL Shipping Label File Type';
        }
        field(592; "DHL Shpg Skip Addr. Validation"; Boolean)
        {
            Caption = 'DHL Shipping Skip Address Validation';
        }
        #endregion
        #region PCH
        field(600; "PCH Archive Request"; Code[20])
        {
            Caption = 'PCH Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(601; "PCH Archive Response"; Code[20])
        {
            Caption = 'PCH Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(610; "PCH Webservice Password"; Text[30])
        {
            Caption = 'PCH Webservice Password';
        }
        field(611; "PCH Webservice User"; Text[30])
        {
            Caption = 'PCH Webservice User';
        }
        field(612; "PCH Webservice License"; Text[30])
        {
            Caption = 'PCH Webservice Licence';
        }
        field(620; "PCH Url"; Code[20])
        {
            Caption = 'PCH Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(640; "PCH Test Mode"; Boolean)
        {
            Caption = 'PCH Test Mode';
        }
        field(680; "PCH Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'PCH Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(690; "PCH Def. Pack. Weight"; Decimal)
        {
            Caption = 'PCH Default Package Weight (kg)';
            MinValue = 0;
        }
        field(691; "PCH Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'PCH Label File Type';
        }
        field(692; "PCH Label Size"; Enum "BET FN Shpg Agt Lbl PCH Lbl Sz")
        {
            Caption = 'PCH Label Size';
        }
        field(693; "PCH Label Layout"; Enum "BET FN Shpg Agt Lbl PCH LblLyo")
        {
            Caption = 'PC Label Layout';
        }
        #endregion
        #region DHL Express
        field(700; "DHL Express Archive Request"; Code[20])
        {
            Caption = 'DHL Express Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(701; "DHL Express Archive Response"; Code[20])
        {
            Caption = 'DHL Express Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(710; "DHL Express Username"; Text[30])
        {
            Caption = 'DHL Express Username';
        }
        field(711; "DHL Express Password"; Text[30])
        {
            Caption = 'DHL Express Password';
        }
        field(712; "DHL Express Account"; Text[30])
        {
            Caption = 'DHL Express Account';
        }
        field(720; "DHL Express Url"; Code[20])
        {
            Caption = 'DHL Express Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(730; "DHL Express Test Url"; Code[20])
        {
            Caption = 'DHL Express Test Url';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(740; "DHL Express Test Mode"; Boolean)
        {
            Caption = 'DHL Express Test Mode';
        }
        field(750; "DHL Express Test Username"; Text[30])
        {
            Caption = 'DHL Express Test Username';
        }
        field(760; "DHL Express Test Password"; Text[30])
        {
            Caption = 'DHL Express Test Password';
        }
        field(761; "DHL Express Test Account"; Text[30])
        {
            Caption = 'DHL Express Test Account';
        }
        field(770; "DHL Express Def. Pickup Time"; Time)
        {
            Caption = 'DHL Express Default Pickup Time';
        }
        field(771; "DHL Express Def. Pack. Length"; Decimal)
        {
            BlankZero = true;
            Caption = 'DHL Express Def. Pack. Length (cm)';
            InitValue = 0.5;
            MaxValue = 120;
            MinValue = 0.5;
        }
        field(772; "DHL Express Def. Pack. Width"; Decimal)
        {
            BlankZero = true;
            Caption = 'DHL Express Def. Pack. Width (cm)';
            InitValue = 0.5;
            MaxValue = 100;
            MinValue = 0.5;
        }
        field(773; "DHL Express Def. Pack. Height"; Decimal)
        {
            BlankZero = true;
            Caption = 'DHL Express Def. Pack. Height (cm)';
            InitValue = 0.5;
            MaxValue = 160;
            MinValue = 0.5;
        }
        field(780; "DHL Express Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'DHL Express Label Report No.';
            MinValue = 0;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(790; "DHL Express Def. Pack. Weight"; Decimal)
        {
            Caption = 'DHL Express Default Package Weight (kg)';
            MinValue = 0;
        }
        field(791; "DHL Express Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'DHL Label File Type Express';
        }
        #endregion

        #region FedEx
        field(800; "FedEx Archive Request"; Code[20])
        {
            Caption = 'FedEx Archive Request';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(801; "FedEx Archive Response"; Code[20])
        {
            Caption = 'FedEx Archive Response';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(802; "FedEx Account Number"; Integer)
        {
            Caption = 'FedEx Account Number';
        }
        field(803; "FedEx Meter Number"; Integer)
        {
            Caption = 'FedEx Meter Number';
        }
        field(804; "FedEx Office Integrator ID"; Integer)
        {
            Caption = 'FedEx Office Integrator ID';
        }
        field(805; "FedEx Product ID"; Code[10])
        {
            Caption = 'FedEx Product ID';
        }
        field(806; "FedEx Product Version"; Integer)
        {
            Caption = 'FedEx Product Version';
        }
        field(807; "FedEx URL"; Code[20])
        {
            Caption = 'FedEx URL';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(808; "FedEx Test Mode"; Boolean)
        {
            Caption = 'FedEx Test Mode';
        }
        field(809; "FedEx Label Report No."; Integer)
        {
            BlankZero = true;
            Caption = 'FedEx Label Report No.';
            MinValue = 0;
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            ValidateTableRelation = false;
        }
        field(810; "FedEx Label File Type"; Enum "BET FN Shpg Agt Lbl File Type")
        {
            Caption = 'FedEx Label File Type';
        }
        field(811; "FedEx Test Account Number"; Integer)
        {
            Caption = 'FedEx Test Account Number';
        }
        field(812; "FedEx Test Meter Number"; Integer)
        {
            Caption = 'FedEx Test Meter Number';
        }
        field(813; "FedEx Test Office Int. ID"; Integer)
        {
            Caption = 'FedEx Test Office Integrator ID';
        }
        field(814; "FedEx Test Product ID"; Code[10])
        {
            Caption = 'FedEx Test Product ID';
        }
        field(815; "FedEx Test Product Version"; Integer)
        {
            Caption = 'FedEx Test Product Version';
        }
        field(816; "FedEx Test URL"; Code[20])
        {
            Caption = 'FedEx Test URL';
            TableRelation = "BET FN Shpg Agt Lbl URL".Code;
        }
        field(817; "FedEx Password"; Text[30])
        {
            Caption = 'FedEx Password';
        }
        field(818; "FedEx Test Password"; Text[30])
        {
            Caption = 'FedEx Test Password';
        }
        field(819; "FedEx Developer Test Key"; Text[30])
        {
            Caption = 'FedEx Developer Test Key';
        }
        field(820; "FedEx Key"; Text[30])
        {
            Caption = 'FedEx Key';
        }
        field(821; "FedEx Shipper Contact"; Code[20])
        {
            Caption = 'FedEx Shipper Contact';
            TableRelation = Contact;
        }
        #endregion

        #region Internal
        field(1000; "Attachment Type for Label"; Code[10])
        {
            Caption = 'Attachment Type for Label';
            TableRelation = "BET FN Attachment Type".Code;
        }
        field(1001; "Create FN Document"; Boolean)
        {
            Caption = 'Create External Document';
        }
        field(1002; "Create Link"; Boolean)
        {
            Caption = 'Create Link';
        }
        field(1003; "Attachment Type for Exp. Doc."; Code[10])
        {
            Caption = 'Attachment Type for Export Documents';
            TableRelation = "BET FN Attachment Type".Code;
        }
        field(1004; "Attachment Type Return Label"; Code[10])
        {
            Caption = 'Attachment Type for Return Label';
            TableRelation = "BET FN Attachment Type".Code;
        }
        field(1010; "Archive Request Files"; Boolean)
        {
            Caption = 'Archive Request Files';
        }
        field(1020; "Archive Reponse Files"; Boolean)
        {
            Caption = 'Archive Reponse Files';

            trigger OnValidate()
            begin
                if not "Archive Reponse Files" then
                    "Archive Reponse only Errors" := false;
            end;
        }
        field(1021; "Archive Reponse only Errors"; Boolean)
        {
            Caption = 'Archive Reponse only Errors';

            trigger OnValidate()
            begin
                if "Archive Reponse only Errors" then
                    "Archive Reponse Files" := true;
            end;
        }
        #endregion
        field(5079200; "UPS own Auth. Count"; Integer)
        {
            CalcFormula = count("BET FN Shipping Agt Own Authn" where("Interface Type" = const(UPS)));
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

