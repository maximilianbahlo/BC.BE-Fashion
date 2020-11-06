/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232678 "Shipping Agent Services Ext" extends "Shipping Agent Services"
{
    // Fashion SAL
    // 
    // BEDAV MTH 07.08.15 Felder 5079208..5079210
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // BEDAV BSF 31.03.16 - neue Felder für DHL, UPS, DPD
    // beterna KWE 20.08.2019 - OnDelete() in COD5232645 ausgelagert

    fields
    {
        field(5079200; "Hang/Lie Goods"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Hang/Lie Goods';
            Description = 'FN';
            InitValue = "Lie Goods";
            OptionCaption = 'Hang Goods,Lie Goods';
            OptionMembers = "Hang Goods","Lie Goods";
        }
        field(5079202; "Free of Charge"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free of Charge';
            Description = 'FN';
        }
        field(5079203; "Our Account No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Our Account No.';
            Description = 'FN';
        }
        field(5079204; "Bill of Lading"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading';
            Description = 'FN';
        }
        field(5079206; "Bill of Lading Form"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading Form';
            Description = 'FN';
            OptionCaption = ' ,General,Nedlloyd,Fashionet';
            OptionMembers = " ",General,Nedlloyd,Fashionet;
        }
        field(5079207; "DPD Label"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Label';
            Description = 'FN';
        }
        field(5079208; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            Description = 'FN';
            TableRelation = "Country/Region";
        }
        field(5079209; "Entry Point Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Point Code';
            Description = 'FN';
            TableRelation = "Entry/Exit Point";
        }
        field(5079210; "Exit Point Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Exit Point Code';
            Description = 'FN';
            TableRelation = "Entry/Exit Point";
        }
        field(5079300; "DHL ProductCode"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL ProductCode';
            Description = 'FN SAL';
        }
        field(5079301; "DHL allow partially delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL allow partially delivery';
            Description = 'FN SAL';
        }
        field(5079302; "DHL Multipack"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Multipack';
            Description = 'FN SAL';
        }
        field(5079303; "DHL Teilnahme"; Code[2])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Teilnahme';
            Description = 'FN SAL';
        }
        field(5079304; "DHL Go Green"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Go Green';
            Description = 'FN SAL';
        }
        field(5079305; "DHL Notification"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Notification';
            Description = 'FN SAL';
            OptionCaption = 'No,Yes,If Mail Address';
            OptionMembers = No,Yes,"If Mail Address";
        }
        field(5079306; "DHL Return Label"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Return Label';
            Description = 'FN SAL';
        }
        field(5079307; "DHL Export Doc."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Export Document';
            Description = 'FN SAL';
        }
        field(5079308; "DHL Notice of non Deliverabil."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Notice of non Deliverability';
            Description = 'FN SAL';
        }
        field(5079309; "DHL Add. Insurance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Add. Insurance';
            Description = 'FN SAL';
        }
        field(5079310; "Insurance Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Amount';
            Description = 'FN SAL';
        }
        field(5079332; "UPS Multipack"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Multipack';
            Description = 'FN SAL';
        }
        field(5079333; "UPS Service Code"; Code[2])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Service Code';
            Description = 'FN SAL';
        }
        field(5079334; "UPS Return Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Return Shipment';
            Description = 'FN SAL';
        }
        field(5079335; "UPS Ret. Ship. Code"; Code[2])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Return Shipment Code';
            Description = 'FN SAL';
        }
        field(5079350; "DPD Ship. Service"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Ship. Service';
            Description = 'FN SAL';
        }
        field(5079351; "PCH ServiceGroupID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH ServiceGroupID';
            Description = 'FN SAL';
        }
        field(5079353; "PCH Basic Sevice Code"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Basic Sevice Code';
            Description = 'FN SAL';
        }
        field(5079354; "PCH Retoure"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Retoure';
            Description = 'FN SAL';
        }
    }
}
