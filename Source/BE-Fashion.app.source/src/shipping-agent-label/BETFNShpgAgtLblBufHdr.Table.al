/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232728 "BET FN Shpg Agt Lbl Buf Hdr"
{
    // beterna LF bsf 23.08.2017 - neues Feld "Pickup"
    // beterna YB 28.08.17 - neue Option in "Interface Type" - "Post CH"
    // beterna YB 28.08.17 - neue Felder für "Post CH" - 5079360 angelegt

    Caption = 'Shipping Agent Label Buffer Header';
    TableType = Temporary;
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(10; "Interface Type"; Enum "BET FN Shipping Agent")
        {
            Caption = 'Interface Type';
        }
        field(20; "Print Label"; Boolean)
        {
            Caption = 'Print Label';
        }
        field(1000; "Shipping Agent Code"; Code[10])
        {
            AccessByPermission = tabledata "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(1001; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(1010; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(1019; "COD Payment Type"; Text[10])
        {
            Caption = 'COD Payment Type';
        }
        field(1020; "Is COD"; Boolean)
        {
            Caption = 'Is COD';
        }
        field(1021; "COD Currency Code"; Code[10])
        {
            Caption = 'COD Currency Code';
            TableRelation = Currency;
        }
        field(1022; "COD Amount"; Decimal)
        {
            Caption = 'COD Total Amount';
            MinValue = 0;
        }
        field(1023; "Bank Account Owner"; Text[30])
        {
            Caption = 'Bank Account Owner';
        }
        field(1024; "Bank Account Number"; Text[15])
        {
            Caption = 'Bank Account Number';
        }
        field(1025; "Bank Code"; Text[15])
        {
            Caption = 'Bank Code';
        }
        field(1026; "Bank Name"; Text[100])
        {
            Caption = 'Bank Name';
        }
        field(1027; "Bank Iban"; Text[34])
        {
            Caption = 'Bank Iban';
        }
        field(1028; "Bank Bic"; Code[11])
        {
            Caption = 'Bank Bic';
        }
        field(1029; "Bank Note"; Text[100])
        {
            Caption = 'Bank Note';
        }
        field(1030; "To Name"; Text[100])
        {
            Caption = 'To Name';
        }
        field(1031; "To Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
        }
        field(1032; "To Address"; Text[100])
        {
            Caption = 'Ship-to Address';
        }
        field(1033; "To Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
        }
        field(1034; "To Post Code"; Code[20])
        {
            Caption = 'Ship-to Post Code';
        }
        field(1035; "To City"; Text[30])
        {
            Caption = 'Ship-to City';
        }
        field(1036; "To Contact"; Text[100])
        {
            Caption = 'Ship-to Contact';
        }
        field(1037; "To County"; Text[30])
        {
            Caption = 'Ship-to County';
        }
        field(1038; "To Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(1039; "To Email"; Text[80])
        {
            Caption = 'To Email';
        }
        field(1040; "From Name"; Text[100])
        {
            Caption = 'From Name';
        }
        field(1041; "From Name 2"; Text[50])
        {
            Caption = 'From Name 2';
        }
        field(1042; "From Address"; Text[100])
        {
            Caption = 'From Address';
        }
        field(1043; "From Address 2"; Text[50])
        {
            Caption = 'From Address 2';
        }
        field(1044; "From Post Code"; Code[20])
        {
            Caption = 'From Post Code';
        }
        field(1045; "From City"; Text[30])
        {
            Caption = 'From City';
        }
        field(1046; "From Contact"; Text[100])
        {
            Caption = 'From Contact';
        }
        field(1047; "From County"; Text[30])
        {
            Caption = 'From County';
        }
        field(1048; "From Country/Region Code"; Code[10])
        {
            Caption = 'From Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(1049; "From Email"; Text[80])
        {
            Caption = 'From Email';
        }
        field(1050; "From Phone"; Text[30])
        {
            Caption = 'From Phone';
        }
        field(1051; "To Phone"; Text[30])
        {
            Caption = 'To Phone';
        }
        field(1052; "From Phone Ext."; Text[4])
        {
            Caption = 'From Phone Extension';
        }
        field(1053; "To Phone Ext."; Text[4])
        {
            Caption = 'To Phone Extension';
        }
        field(1060; "From Street No."; Text[30])
        {
            Caption = 'From Street No.';
        }
        field(1061; "To Street No."; Text[30])
        {
            Caption = 'To Street No.';
        }
        field(1070; "From Fax. No."; Text[30])
        {
            Caption = 'From Fax. No.';
        }
        field(1071; "To Fax. No."; Text[30])
        {
            Caption = 'To Fax. No.';
        }
        field(1080; "From Salutation"; Text[30])
        {
            Caption = 'From Salutation';
        }
        field(1081; "To Salutation"; Text[30])
        {
            Caption = 'To Salutation';
        }
        field(1090; "Ship. Reference No."; Text[30])
        {
            Caption = 'Ship. Reference No.';
        }
        field(1100; "Ext. Doc. No."; Text[35])
        {
            Caption = 'Ext. Doc. No.';
        }
        field(1200; Notification; Enum "BET FN Shpg Agt Lbl Notif")
        {
            Caption = 'Notification';
        }
        field(1250; "Freight Payer"; Enum "BET FN Shpg Agt Lbl Frt Payer")
        {
            Caption = 'Freight Payer';
        }
        field(1300; "Insurance Amount"; Decimal)
        {
            Caption = 'Insurance Amount';
        }
        field(1400; Pickup; Boolean)
        {
            Caption = 'Pickup';
        }
        field(1401; "Pickup Date"; Date)
        {
            Caption = 'Pickup Date';
        }
        field(1402; "Pickup Time"; Time)
        {
            Caption = 'Pickup Date';
        }
        field(1500; Incoterm; Code[3])
        {
            Caption = 'Incoterm';
        }
        field(2000; "DHL Verfahren"; Code[2])
        {
            Caption = 'DHL Verfahren';
        }
        field(3000; "Customs Declaration Value"; Decimal)
        {
            Caption = 'Customs Declaration Value';
        }
        field(5079200; "Own Auth. Type"; Option)
        {
            Caption = 'Own Auth. Type';
            OptionCaption = ' ,Location';
            OptionMembers = " ",Location;
        }
        field(5079201; "Own Auth. Code"; Code[10])
        {
            Caption = 'Own Auth. Code';
            TableRelation = if ("Own Auth. Type" = const(Location)) Location.Code;
        }
        #region DHL
        field(5079300; "DHL ProductCode"; Code[10])
        {
            Caption = 'DHL ProductCode';
        }
        field(5079301; "DHL allow partially delivery"; Boolean)
        {
            Caption = 'DHL allow partially delivery';
        }
        field(5079302; "DHL Multipack"; Boolean)
        {
            Caption = 'DHL Multipack';
        }
        field(5079303; "DHL Receiver Type"; Enum "BET FN DHL Receiver Type")
        {
            Caption = 'DHL Receiver Type';
        }
        field(5079304; "DHL Packstation No."; Text[30])
        {
            Caption = 'DHL Packstation No.';
        }
        field(5079305; "DHL Post No."; Text[30])
        {
            Caption = 'DHL Post No.';
        }
        field(5079306; "DHL Shop No."; Text[30])
        {
            Caption = 'DHL Shop No.';
        }
        field(5079307; "DHL Retoure"; Boolean)
        {
            Caption = 'DHL Retoure';
        }
        field(5079308; "DHL Teilnahme"; Code[2])
        {
            Caption = 'DHL Teilnahme';
        }
        field(5079309; "DHL Go Green"; Boolean)
        {
            Caption = 'DHL Go Green';
        }
        field(5079310; "DHL Return Label"; Boolean)
        {
            Caption = 'DHL Return Label';
        }
        field(5079311; "DHL Export Doc."; Boolean)
        {
            Caption = 'DHL Export Document';
        }
        field(5079312; "DHL Notice of non Deliverabil."; Boolean)
        {
            Caption = 'DHL Notice of non Deliverability';
        }
        field(5079313; "DHL Add. Insurance"; Boolean)
        {
            Caption = 'DHL Add. Insurance';
        }
        field(5079314; "DHL Billing Account Number"; Text[20])
        {

            Caption = 'DHL Billing Account Number';
        }
        #endregion DHL
        #region UPS
        field(5079330; "UPS Customer Context"; Text[20])
        {
            Caption = 'UPS Customer Context';
            Description = 'max. 512 - bei uns 20 wg. Belegnr.';
        }
        field(5079331; "UPS Goods Description"; Text[35])
        {
            Caption = 'UPS Goods Description';
        }
        field(5079332; "UPS Multipack"; Boolean)
        {
            Caption = 'UPS Multipack';
        }
        field(5079333; "UPS Service Code"; Code[2])
        {
            Caption = 'UPS Service Code';
        }
        field(5079334; "UPS Return Shipment"; Boolean)
        {
            Caption = 'UPS Return Shipment';
        }
        field(5079335; "UPS Ret. Ship. Code"; Code[2])
        {
            Caption = 'UPS Return Shipment Code';
        }
        field(5079336; "UPS Shipment Digest"; Blob)
        {
            Caption = 'UPS Shipment Digest';
        }
        #endregion UPS
        #region DPD
        field(5079350; "DPD Ship. Service"; Text[30])
        {
            Caption = 'DPD Ship. Service';
        }
        field(5079351; "DPD COD"; Boolean)
        {
            Caption = 'DPD COD';
        }
        field(5079352; "DPD Predict"; Boolean)
        {
            Caption = 'DPD Predict';
        }
        field(5079353; "DPD Return"; Boolean)
        {
            Caption = 'DPD Return';
        }
        field(5079354; "DPD Shop Del./Ret."; Boolean)
        {
            Caption = 'DPD Shop Delivery/Return';
        }
        field(5079355; "DPD Complete Delivery"; Boolean)
        {
            Caption = 'DPD Complete Delivery';
        }
        field(5079356; "DPD ex Works Delivery"; Boolean)
        {
            Caption = 'DPD ex Works Delivery';
        }
        field(5079357; "DPD Shop ID"; Code[4])
        {
            Caption = 'DPD Shop ID';
        }
        #endregion DPD
        #region PCH
        field(5079360; "PCH GAS Retoure"; Boolean)
        {
            Caption = 'PCH GAS';
        }
        #endregion PCH
        #region DHL Express
        field(5079400; "DHL Express Service Type"; Text[1])
        {
            Caption = 'DHL Express Service Type';
        }
        field(5079401; "DHL Ex. Transport Insurance"; Boolean)
        {
            Caption = 'DHL Express Transport Insurance';
        }
        field(5079402; "DHL Ex. Early Delivery before8"; Boolean)
        {
            Caption = 'DHL Express Early Delivery before 8:00am';
        }
        field(5079403; "DHL Ex. Evening Delivery 17-22"; Boolean)
        {
            Caption = 'DHL Express Evening Delivery 17:00-22:00';
        }
        field(5079404; "DHL Ex. Saturday deliv. natio."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery national';
        }
        field(5079405; "DHL Ex. Saturday deliv. inter."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery international';
        }
        field(5079406; "DHL Ex.Sundays/Holidays Deliv."; Boolean)
        {
            Caption = 'DHL Express Sundays and Holidays Delivery';
        }
        field(5079407; "DHL Ex. Late Pickup"; Boolean)
        {
            Caption = 'DHL Express Late Pickup';
        }
        field(5079408; "DHL Ex. Saturday Pickup"; Boolean)
        {
            Caption = 'DHL Express Saturday Pickup';
        }
        field(5079409; "DHL Ex. Hold for Collection"; Boolean)
        {
            Caption = 'DHL Express Hold for Collection';
        }
        field(5079410; "DHL Ex. Neutral Delivery"; Boolean)
        {
            Caption = 'DHL Express Neutral Delivery';
        }
        field(5079411; "DHL Ex. Duties and Taxes Paid"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
        }
        field(5079412; "DHL Ex. Import Billing"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
        }
        field(5079413; "DHL Ex. Deliv. on Appointment"; Boolean)
        {
            Caption = 'DHL Express Delivery on Appointment';
        }
        field(5079414; "DHL Express Return Label"; Boolean)
        {
            Caption = 'DHL Express Return Label';
        }
        field(5079415; "DHL Ex. Data Staging"; Enum "BET FN DHL Exps Data Staging")
        {
            Caption = 'DHL Express Data Staging';
        }
        #endregion DHL Express
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

