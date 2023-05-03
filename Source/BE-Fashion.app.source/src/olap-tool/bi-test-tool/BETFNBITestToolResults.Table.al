/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
table 5407644 "BET FN BI Test Tool Results"
{
    // BEDAV CLI 05.11.2015 neue Felder
    //                   10             Brand                     Marke                     Code10
    //                   11             Item Category Code        Artikelkategorie Code     Code10
    //                   12             Main Waregroup            Hauptwarengruppe          Code10
    //                   13             Season                    Saison                    Code10
    //                   14             Division                  Warenart                  Code10

    Caption = 'BI Test Tool Results';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Request ID';
        }
        field(3; LineType; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
        }
        field(4; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(5; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(6; "Error Exists"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Exists';
        }
        field(7; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(8; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
        }
        field(9; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(10; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
        }
        field(11; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
        }
        field(12; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
        }
        field(13; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season';
        }
        field(14; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division';
        }
        field(100; "NAV Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Quantity';
        }
        field(101; "NAV Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Cost Amount';
        }
        field(102; "NAV Sale Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Gross Value';
        }
        field(103; "NAV Sale Margin"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Margin';
        }
        field(104; "NAV Sale Quantity LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Quantity LP';
        }
        field(105; "NAV Sale Gross Amount LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Gross Amount LP';
        }
        field(106; "NAV Sale Average Gross Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Average Gross Price';
        }
        field(107; "NAV Sale Disc Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Disc Amount Gross';
        }
        field(108; "NAV Purch Quantity Incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Quantity Incl CrMemo';
        }
        field(109; "NAV Purch Quantity Incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Quantity Incl Transfer';
        }
        field(110; "NAV Purch Cost Amt Incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Cost Amt Incl CrMemo';
        }
        field(111; "NAV Purch Cost Amt Incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Cost Amt Incl Transfer';
        }
        field(112; "NAV Purch Gross Value Incl CrM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Gross Value Incl CrMemo';
        }
        field(113; "NAV Purch Gross Value Incl Tra"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Gross Value Incl Transfer';
        }
        field(114; "NAV Purch Margin Sale Incl CrM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Margin Sale Incl CrM';
        }
        field(115; "NAV Purch Margin Sale Incl Tra"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Purch Margin Sale Incl Tra';
        }
        field(116; "NAV Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Inventory Quantity';
        }
        field(117; "NAV Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Inventory Cost Amount';
        }
        field(118; "NAV Inventory Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Inventory Gross Amount';
        }
        field(119; "NAV Inventory Margin Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Inventory Margin Sale';
        }
        field(120; "NAV Disc Amt Gross Incl Deduce"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Disc Amt Gross Incl Deduce';
        }
        field(121; "NAV Deducer Amt Expected Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Deducer Amt Expected Rate';
        }
        field(122; "NAV Disc Amt Gross Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Disc Amt Gross Rate';
        }
        field(123; "NAV Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Gross Profit';
        }
        field(124; "NAV Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Sale Rate Cost Amount';
        }
        field(125; "NAV LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV LUG';
        }
        field(126; "NAV Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Order Quantity';
        }
        field(127; "NAV Order Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Order Cost Amount';
        }
        field(128; "NAV Order Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Order Gross Amount';
        }
        field(129; "NAV Order Margin Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'NAV Order Margin Sale';
        }
        field(200; "BI Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Quantity';
        }
        field(201; "BI Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Cost Amount';
        }
        field(202; "BI Sale Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Gross Amount';
        }
        field(203; "BI Sale Margin"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Margin';
        }
        field(204; "BI Sale Quantity LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Quantity LP';
        }
        field(205; "BI Sale Gross Amount LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Gross Amount LP';
        }
        field(206; "BI Sale Average Gross Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Average Gross Price';
        }
        field(207; "BI Sale Disc Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Disc Amount Gross';
        }
        field(208; "BI Purch Quantity Incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Quantity Incl CrMemo';
        }
        field(209; "BI Purch Quantity Incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Quantity Incl Transfer';
        }
        field(210; "BI Purch Cost Amt Incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Cost Amt Incl CrMemo';
        }
        field(211; "BI Purch Cost Amt Incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Cost Amt Incl Transfer';
        }
        field(212; "BI Purch Gross Value Incl CrM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Gross Value Incl CrMemo';
        }
        field(213; "BI Purch Gross Value Incl Tra"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Gross Value Incl Transfer';
        }
        field(214; "BI Purch Margin Sale Incl CrM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Margin Sale Incl CrM';
        }
        field(215; "BI Purch Margin Sale Incl Tra"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Purch Margin Sale Incl Tra';
        }
        field(216; "BI Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Inventory Quantity';
        }
        field(217; "BI Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Inventory Cost Amount';
        }
        field(218; "BI Inventory Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Inventory Gross Amount';
        }
        field(219; "BI Inventory Margin Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Inventory Margin Sale';
        }
        field(220; "BI Disc Amt Gross Incl Deduce"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Disc Amt Gross Incl Deduce';
        }
        field(221; "BI Deducer Amt Expected Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Deducer Amt Expected Rate';
        }
        field(222; "BI Disc Amt Gross Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Disc Amt Gross Rate';
        }
        field(223; "BI Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Gross Profit';
        }
        field(224; "BI Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Sale Rate Cost Amount';
        }
        field(225; "BI LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI LUG';
        }
        field(226; "BI Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Order Quantity';
        }
        field(227; "BI Order Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Order Cost Amount';
        }
        field(228; "BI Order Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Order Gross Amount';
        }
        field(229; "BI Order Margin Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BI Order Margin Sale';
        }
    }

    keys
    {
        key(Key1; "Rec ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}