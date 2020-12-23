/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232678 "BET FN Shipping Agt Servs Ext" extends "Shipping Agent Services"
{
    // Fashion SAL
    // 
    // BEDAV MTH 07.08.15 Felder 5079208..5079210
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // BEDAV BSF 31.03.16 - neue Felder für DHL, UPS, DPD
    // beterna KWE 20.08.2019 - OnDelete() in COD5232645 ausgelagert

    fields
    {
        field(5079200; "BET FN Hang Lie Goods"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Hang/Lie Goods';
            InitValue = "Lie Goods";
            OptionCaption = 'Hang Goods,Lie Goods';
            OptionMembers = "Hang Goods","Lie Goods";
        }
        field(5079202; "BET FN Free Of Charge"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free of Charge';
        }
        field(5079203; "BET FN Our Account No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Our Account No.';
        }
        field(5079204; "BET FN Bill Of Freight"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading';
        }
        field(5079206; "BET FN Bill Of Freight Form"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading Form';
            OptionCaption = ' ,General,Nedlloyd,Fashionet';
            OptionMembers = " ",General,Nedlloyd,Fashionet;
        }
        #region [shipping-agent-label]
        field(5079207; "BET FN DPD Label"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Label';
        }
        #endregion [shipping-agent-label]
        field(5079208; "BET FN Country Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5079209; "BET FN Entry Point Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Point Code';
            TableRelation = "Entry/Exit Point";
        }
        field(5079210; "BET FN Exit Point Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Exit Point Code';
            TableRelation = "Entry/Exit Point";
        }
        #region [shipping-agent-label]
        field(5079300; "BET FN DHL Product Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL ProductCode';
        }
        field(5079301; "BET FN DHL Allowance Part Dlvy"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL allow partially delivery';
        }
        field(5079302; "BET FN DHL Multipack"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Multipack';
        }
        field(5079303; "BET FN DHL Participation"; Code[2])
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Teilnahme';
        }
        field(5079304; "BET FN DHL Go Green"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Go Green';
        }
        field(5079305; "BET FN DHL Notification"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Notification';
            OptionCaption = 'No,Yes,If Mail Address';
            OptionMembers = No,Yes,"If Mail Address";
        }
        field(5079306; "BET FN DHL Return Label"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Return Label';
        }
        field(5079307; "BET FN DHL Export Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Export Document';
        }
        field(5079308; "BET FN DHL Notice Of Non Dlvby"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Notice of non Deliverability';
        }
        field(5079309; "BET FN DHL Additional Insur"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DHL Add. Insurance';
        }
        field(5079310; "BET FN Insurance Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Amount';
        }
        field(5079332; "BET FN UPS Multipack"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Multipack';
        }
        field(5079333; "BET FN UPS Service Code"; Code[2])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Service Code';
        }
        field(5079334; "BET FN UPS Return Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Return Shipment';
        }
        field(5079335; "BET FN UPS Return Shpt Code"; Code[2])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Return Shipment Code';
        }
        field(5079350; "BET FN DPD Shipping Service"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'DPD Ship. Service';
        }
        field(5079351; "BET FN PCH Service Group ID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH ServiceGroupID';
        }
        field(5079353; "BET FN PCH Basic Service Code"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Basic Sevice Code';
        }
        field(5079354; "BET FN PCH Return"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'PCH Retoure';
        }
        #endregion [shipping-agent-label]
    }
}
