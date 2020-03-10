table 5232728 "Ship. Ag. Label Buffer Header"
{
    // beterna LF bsf 23.08.2017 - neues Feld "Pickup"
    // beterna YB 28.08.17 - neue Option in "Interface Type" - "Post CH"
    // beterna YB 28.08.17 - neue Felder für "Post CH" - 5079360 angelegt

    Caption = 'Ship. Ag. Label Buffer Header';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(10; "Interface Type"; Option)
        {
            Caption = 'Interface Type';
            OptionCaption = ' ,DHL Intraship,DPD Cloud,UPS,GLS,Core DPD,DHL Versenden,Post CH,DHL Express';
            OptionMembers = " ","DHL Intraship","DPD Cloud",UPS,GLS,"Core DPD","DHL Versenden","Post CH","DHL Express";
        }
        field(20; "Print Label"; Boolean)
        {
            Caption = 'Print Label';
        }
        field(1000; "Shipping Agent Code"; Code[10])
        {
            AccessByPermission = TableData "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(1001; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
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
        field(1026; "Bank Name"; Text[30])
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
        field(1030; "To Name"; Text[50])
        {
            Caption = 'To Name';
        }
        field(1031; "To Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
        }
        field(1032; "To Address"; Text[50])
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
        field(1036; "To Contact"; Text[50])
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
        field(1040; "From Name"; Text[50])
        {
            Caption = 'From Name';
        }
        field(1041; "From Name 2"; Text[50])
        {
            Caption = 'From Name 2';
        }
        field(1042; "From Address"; Text[50])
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
        field(1046; "From Contact"; Text[50])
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
            Description = 'BEDAV BSF 19.09.2016 - Bedav Ticket ID #943';
        }
        field(1100; "Ext. Doc. No."; Text[35])
        {
            Caption = 'Ext. Doc. No.';
            Description = 'BEDAV BSF 19.09.2016 - Bedav Ticket ID #943';
        }
        field(1200; Notification; Option)
        {
            Caption = 'Notification';
            OptionCaption = 'No,Yes,If Mail Address';
            OptionMembers = No,Yes,"If Mail Address";
        }
        field(1250; "Freight Payer"; Option)
        {
            Caption = 'Freight Payer';
            DataClassification = ToBeClassified;
            OptionCaption = 'Shipper is Payer,Bill-to Receiver,Bill-to third Party';
            OptionMembers = "Shipper is Payer","Bill-to Receiver","Bill-to third Party";
        }
        field(1300; "Insurance Amount"; Decimal)
        {
            Caption = 'Insurance Amount';
        }
        field(1400; Pickup; Boolean)
        {
            Caption = 'Pickup';
            Description = 'beterna bsf 23.08.2017';
        }
        field(1401; "Pickup Date"; Date)
        {
            Caption = 'Pickup Date';
            Description = 'beterna bsf 23.08.2017';
        }
        field(1402; "Pickup Time"; Time)
        {
            Caption = 'Pickup Date';
            DataClassification = ToBeClassified;
            Description = 'beterna bsf 22.10.2018';
        }
        field(1500; Incoterm; Code[3])
        {
            Caption = 'Incoterm';
            DataClassification = ToBeClassified;
        }
        field(2000; "DHL Verfahren"; Code[2])
        {
            Caption = 'DHL Verfahren';
            Description = 'DHL';
        }
        field(3000; "Customs Declaration Value"; Decimal)
        {
            Caption = 'Customs Declaration Value';
            DataClassification = ToBeClassified;
            Description = 'beterna bsf 23.10.2018';
        }
        field(60000; "Own Auth. Type"; Option)
        {
            Caption = 'Own Auth. Type';
            Description = 'BEDAV BSF 19.09.2016 - Bedav Ticket ID #943';
            OptionCaption = ' ,Location';
            OptionMembers = " ",Location;
        }
        field(60010; "Own Auth. Code"; Code[10])
        {
            Caption = 'Own Auth. Code';
            Description = 'BEDAV BSF 19.09.2016 - Bedav Ticket ID #943';
            TableRelation = IF ("Own Auth. Type" = CONST(Location)) Location.Code;
        }
        field(5079300; "DHL ProductCode"; Code[10])
        {
            Caption = 'DHL ProductCode';
            Description = 'DHL';
        }
        field(5079301; "DHL allow partially delivery"; Boolean)
        {
            Caption = 'DHL allow partially delivery';
            Description = 'DHL';
        }
        field(5079302; "DHL Multipack"; Boolean)
        {
            Caption = 'DHL Multipack';
            Description = 'DHL';
        }
        field(5079303; "DHL Receiver Type"; Option)
        {
            Caption = 'DHL Receiver Type';
            Description = 'DHL';
            OptionCaption = 'Address,Packstation,Post Office,Parcel Shop';
            OptionMembers = Address,Packstation,"Post Office","Parcel Shop";
        }
        field(5079304; "DHL Packstation No."; Text[30])
        {
            Caption = 'DHL Packstation No.';
            Description = 'DHL';
        }
        field(5079305; "DHL Post No."; Text[30])
        {
            Caption = 'DHL Post No.';
            Description = 'DHL';
        }
        field(5079306; "DHL Shop No."; Text[30])
        {
            Caption = 'DHL Shop No.';
            Description = 'DHL';
        }
        field(5079307; "DHL Retoure"; Boolean)
        {
            Caption = 'DHL Retoure';
            Description = 'DHL';
        }
        field(5079308; "DHL Teilnahme"; Code[2])
        {
            Caption = 'DHL Teilnahme';
            Description = 'DHL';
        }
        field(5079309; "DHL Go Green"; Boolean)
        {
            Caption = 'DHL Go Green';
            Description = 'DHL';
        }
        field(5079310; "DHL Return Label"; Boolean)
        {
            Caption = 'DHL Return Label';
            Description = 'DHL';
        }
        field(5079311; "DHL Export Doc."; Boolean)
        {
            Caption = 'DHL Export Document';
            Description = 'DHL';
        }
        field(5079312; "DHL Notice of non Deliverabil."; Boolean)
        {
            Caption = 'DHL Notice of non Deliverability';
            Description = 'FN SAL';
        }
        field(5079313; "DHL Add. Insurance"; Boolean)
        {
            Caption = 'DHL Add. Insurance';
            Description = 'FN SAL';
        }
        field(5079314; "DHL Billing Account Number"; Text[20])
        {
            Caption = 'DHL Billing Account Number';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079330; "UPS Customer Context"; Text[20])
        {
            Caption = 'UPS Customer Context';
            Description = 'max. 512 - bei uns 20 wg. Belegnr.';
        }
        field(5079331; "UPS Goods Description"; Text[35])
        {
            Caption = 'UPS Goods Description';
            Description = 'UPS';
        }
        field(5079332; "UPS Multipack"; Boolean)
        {
            Caption = 'UPS Multipack';
            Description = 'UPS';
        }
        field(5079333; "UPS Service Code"; Code[2])
        {
            Caption = 'UPS Service Code';
            Description = 'UPS';
        }
        field(5079334; "UPS Return Shipment"; Boolean)
        {
            Caption = 'UPS Return Shipment';
            Description = 'UPS';
        }
        field(5079335; "UPS Ret. Ship. Code"; Code[2])
        {
            Caption = 'UPS Return Shipment Code';
            Description = 'UPS';
        }
        field(5079336; "UPS Shipment Digest"; BLOB)
        {
            Caption = 'UPS Shipment Digest';
            Description = 'UPS';
        }
        field(5079350; "DPD Ship. Service"; Text[30])
        {
            Caption = 'DPD Ship. Service';
            Description = 'DPD Cloud/Core';
        }
        field(5079351; "DPD COD"; Boolean)
        {
            Caption = 'DPD COD';
            Description = 'DPD Core';
        }
        field(5079352; "DPD Predict"; Boolean)
        {
            Caption = 'DPD Predict';
            Description = 'DPD Core';
        }
        field(5079353; "DPD Return"; Boolean)
        {
            Caption = 'DPD Return';
            Description = 'DPD Core';
        }
        field(5079354; "DPD Shop Del./Ret."; Boolean)
        {
            Caption = 'DPD Shop Delivery/Return';
            Description = 'DPD Core';
        }
        field(5079355; "DPD Complete Delivery"; Boolean)
        {
            Caption = 'DPD Complete Delivery';
            Description = 'DPD Core';
        }
        field(5079356; "DPD ex Works Delivery"; Boolean)
        {
            Caption = 'DPD ex Works Delivery';
            Description = 'DPD Core';
        }
        field(5079357; "DPD Shop ID"; Code[4])
        {
            Caption = 'DPD Shop ID';
            Description = 'DPD Core';
        }
        field(5079360; "PCH GAS Retoure"; Boolean)
        {
            Caption = 'PCH GAS';
            Description = 'PCH';
        }
        field(5079400; "DHL Express Service Type"; Text[1])
        {
            Caption = 'DHL Express Service Type';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079401; "DHL Ex. Transport Insurance"; Boolean)
        {
            Caption = 'DHL Express Transport Insurance';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079402; "DHL Ex. Early Delivery before8"; Boolean)
        {
            Caption = 'DHL Express Early Delivery before 8:00am';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079403; "DHL Ex. Evening Delivery 17-22"; Boolean)
        {
            Caption = 'DHL Express Evening Delivery 17:00-22:00';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079404; "DHL Ex. Saturday deliv. natio."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery national';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079405; "DHL Ex. Saturday deliv. inter."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery international';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079406; "DHL Ex.Sundays/Holidays Deliv."; Boolean)
        {
            Caption = 'DHL Express Sundays and Holidays Delivery';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079407; "DHL Ex. Late Pickup"; Boolean)
        {
            Caption = 'DHL Express Late Pickup';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079408; "DHL Ex. Saturday Pickup"; Boolean)
        {
            Caption = 'DHL Express Saturday Pickup';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079409; "DHL Ex. Hold for Collection"; Boolean)
        {
            Caption = 'DHL Express Hold for Collection';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079410; "DHL Ex. Neutral Delivery"; Boolean)
        {
            Caption = 'DHL Express Neutral Delivery';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079411; "DHL Ex. Duties and Taxes Paid"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079412; "DHL Ex. Import Billing"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079413; "DHL Ex. Deliv. on Appointment"; Boolean)
        {
            Caption = 'DHL Express Delivery on Appointment';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079414; "DHL Express Return Label"; Boolean)
        {
            Caption = 'DHL Express Return Label';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(5079415; "DHL Ex. Data Staging"; Option)
        {
            Caption = 'DHL Express Data Staging';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
            OptionCaption = ' ,3 Months,6 Months,12 Months,24 Months';
            OptionMembers = " ","3 Months","6 Months","12 Months","24 Months";
        }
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

