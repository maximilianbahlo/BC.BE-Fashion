/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
table 5407644 "BET FN BI Test Tool Results"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    //                   10             Brand                     Marke                     Code10
    //                   11             Item Category Code        Artikelkategorie Code     Code10
    //                   12             Main Waregroup            Hauptwarengruppe          Code10
    //                   13             Season                    Saison                    Code10
    //                   14             Division                  Warenart                  Code10

    Caption = 'BI Test Tool Results';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(3; LineType; Text[30])
        {
            Caption = 'Line Type';
        }
        field(4; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the value of the Start Date field.';
        }
        field(5; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the value of the End Date field.';
        }
        field(6; "Error Exists"; Boolean)
        {
            Caption = 'Error Exists';
            ToolTip = 'Specifies the value of the Error Exists field.';
        }
        field(7; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(8; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the value of the Variant Code field.';
        }
        field(9; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(10; Brand; Code[10])
        {
            Caption = 'Brand';
            ToolTip = 'Specifies the value of the Brand field.';
        }
        field(11; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the value of the Item Category Code field.';
        }
        field(12; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            ToolTip = 'Specifies the value of the Main Waregroup field.';
        }
        field(13; Season; Code[10])
        {
            Caption = 'Season';
            ToolTip = 'Specifies the value of the Season field.';
        }
        field(14; Division; Code[10])
        {
            Caption = 'Division';
            ToolTip = 'Specifies the value of the Division field.';
        }
        field(100; "NAV Sale Quantity"; Decimal)
        {
            Caption = 'NAV Sale Quantity';
            ToolTip = 'Specifies the value of the NAV Sale Quantity field.';
        }
        field(101; "NAV Sale Cost Amount"; Decimal)
        {
            Caption = 'NAV Sale Cost Amount';
            ToolTip = 'Specifies the value of the NAV Sale Cost Amount field.';
        }
        field(102; "NAV Sale Gross Amount"; Decimal)
        {
            Caption = 'NAV Sale Gross Value';
            ToolTip = 'Specifies the value of the NAV Sale Gross Value field.';
        }
        field(103; "NAV Sale Margin"; Decimal)
        {
            Caption = 'NAV Sale Margin';
            ToolTip = 'Specifies the value of the NAV Sale Margin field.';
        }
        field(104; "NAV Sale Quantity LP"; Decimal)
        {
            Caption = 'NAV Sale Quantity LP';
        }
        field(105; "NAV Sale Gross Amount LP"; Decimal)
        {
            Caption = 'NAV Sale Gross Amount LP';
        }
        field(106; "NAV Sale Average Gross Price"; Decimal)
        {
            Caption = 'NAV Sale Average Gross Price';
            ToolTip = 'Specifies the value of the NAV Sale Average Gross Price field.';
        }
        field(107; "NAV Sale Disc Amount Gross"; Decimal)
        {
            Caption = 'NAV Sale Disc Amount Gross';
            ToolTip = 'Specifies the value of the NAV Sale Disc Amount Gross field.';
        }
        field(108; "NAV Purch Quantity Incl CrMemo"; Decimal)
        {
            Caption = 'NAV Purch Quantity Incl CrMemo';
            ToolTip = 'Specifies the value of the NAV Purch Quantity Incl CrMemo field.';
        }
        field(109; "NAV Purch Quantity Incl Trans"; Decimal)
        {
            Caption = 'NAV Purch Quantity Incl Transfer';
            ToolTip = 'Specifies the value of the NAV Purch Quantity Incl Transfer field.';
        }
        field(110; "NAV Purch Cost Amt Incl CrMemo"; Decimal)
        {
            Caption = 'NAV Purch Cost Amt Incl CrMemo';
            ToolTip = 'Specifies the value of the NAV Purch Cost Amt Incl CrMemo field.';
        }
        field(111; "NAV Purch Cost Amt Incl Trans"; Decimal)
        {
            Caption = 'NAV Purch Cost Amt Incl Transfer';
            ToolTip = 'Specifies the value of the NAV Purch Cost Amt Incl Transfer field.';
        }
        field(112; "NAV Purch Gross Value Incl CrM"; Decimal)
        {
            Caption = 'NAV Purch Gross Value Incl CrMemo';
            ToolTip = 'Specifies the value of the NAV Purch Gross Value Incl CrMemo field.';
        }
        field(113; "NAV Purch Gross Value Incl Tra"; Decimal)
        {
            Caption = 'NAV Purch Gross Value Incl Transfer';
            ToolTip = 'Specifies the value of the NAV Purch Gross Value Incl Transfer field.';
        }
        field(114; "NAV Purch Margin Sale Incl CrM"; Decimal)
        {
            Caption = 'NAV Purch Margin Sale Incl CrM';
            ToolTip = 'Specifies the value of the NAV Purch Margin Sale Incl CrM field.';
        }
        field(115; "NAV Purch Margin Sale Incl Tra"; Decimal)
        {
            Caption = 'NAV Purch Margin Sale Incl Tra';
            ToolTip = 'Specifies the value of the NAV Purch Margin Sale Incl Tra field.';
        }
        field(116; "NAV Inventory Quantity"; Decimal)
        {
            Caption = 'NAV Inventory Quantity';
            ToolTip = 'Specifies the value of the NAV Inventory Quantity field.';
        }
        field(117; "NAV Inventory Cost Amount"; Decimal)
        {
            Caption = 'NAV Inventory Cost Amount';
            ToolTip = 'Specifies the value of the NAV Inventory Cost Amount field.';
        }
        field(118; "NAV Inventory Gross Amount"; Decimal)
        {
            Caption = 'NAV Inventory Gross Amount';
            ToolTip = 'Specifies the value of the NAV Inventory Gross Value field.';
        }
        field(119; "NAV Inventory Margin Sale"; Decimal)
        {
            Caption = 'NAV Inventory Margin Sale';
            ToolTip = 'Specifies the value of the NAV Inventory Margin Sale field.';
        }
        field(120; "NAV Disc Amt Gross Incl Deduce"; Decimal)
        {
            Caption = 'NAV Disc Amt Gross Incl Deduce';
            ToolTip = 'Specifies the value of the NAV Disc Amt Gross Incl Deduce field.';
        }
        field(121; "NAV Deducer Amt Expected Rate"; Decimal)
        {
            Caption = 'NAV Deducer Amt Expected Rate';
            ToolTip = 'Specifies the value of the NAV Deducer Amt Expected Rate field.';
        }
        field(122; "NAV Disc Amt Gross Rate"; Decimal)
        {
            Caption = 'NAV Disc Amt Gross Rate';
            ToolTip = 'Specifies the value of the NAV Disc Amt Gross Rate field.';
        }
        field(123; "NAV Sale Gross Profit"; Decimal)
        {
            Caption = 'NAV Sale Gross Profit';
            ToolTip = 'Specifies the value of the NAV Gross Profit field.';
        }
        field(124; "NAV Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'NAV Sale Rate Cost Amount';
            ToolTip = 'Specifies the value of the NAV Gross Profit Rate field.';
        }
        field(125; "NAV LUG"; Decimal)
        {
            Caption = 'NAV LUG';
            ToolTip = 'Specifies the value of the NAV LUG field.';
        }
        field(126; "NAV Order Quantity"; Decimal)
        {
            Caption = 'NAV Order Quantity';
            ToolTip = 'Specifies the value of the NAV Order Quantity field.';
        }
        field(127; "NAV Order Cost Amount"; Decimal)
        {
            Caption = 'NAV Order Cost Amount';
            ToolTip = 'Specifies the value of the NAV Order Cost Amount field.';
        }
        field(128; "NAV Order Gross Amount"; Decimal)
        {
            Caption = 'NAV Order Gross Amount';
            ToolTip = 'Specifies the value of the NAV Order Gross Value field.';
        }
        field(129; "NAV Order Margin Sale"; Decimal)
        {
            Caption = 'NAV Order Margin Sale';
            ToolTip = 'Specifies the value of the NAV Order Margin Sale field.';
        }
        field(200; "BI Sale Quantity"; Decimal)
        {
            Caption = 'BI Sale Quantity';
            ToolTip = 'Specifies the value of the BI Sale Quantity field.';
        }
        field(201; "BI Sale Cost Amount"; Decimal)
        {
            Caption = 'BI Sale Cost Amount';
            ToolTip = 'Specifies the value of the BI Sale Cost Amount field.';
        }
        field(202; "BI Sale Gross Amount"; Decimal)
        {
            Caption = 'BI Sale Gross Amount';
            ToolTip = 'Specifies the value of the BI Sale Gross Amount field.';
        }
        field(203; "BI Sale Margin"; Decimal)
        {
            Caption = 'BI Sale Margin';
            ToolTip = 'Specifies the value of the BI Sale Margin field.';
        }
        field(204; "BI Sale Quantity LP"; Decimal)
        {
            Caption = 'BI Sale Quantity LP';
        }
        field(205; "BI Sale Gross Amount LP"; Decimal)
        {
            Caption = 'BI Sale Gross Amount LP';
        }
        field(206; "BI Sale Average Gross Price"; Decimal)
        {
            Caption = 'BI Sale Average Gross Price';
            ToolTip = 'Specifies the value of the BI Sale Average Gross Price field.';
        }
        field(207; "BI Sale Disc Amount Gross"; Decimal)
        {
            Caption = 'BI Sale Disc Amount Gross';
            ToolTip = 'Specifies the value of the BI Sale Disc Amount Gross field.';
        }
        field(208; "BI Purch Quantity Incl CrMemo"; Decimal)
        {
            Caption = 'BI Purch Quantity Incl CrMemo';
            ToolTip = 'Specifies the value of the BI Purch Quantity Incl CrMemo field.';
        }
        field(209; "BI Purch Quantity Incl Trans"; Decimal)
        {
            Caption = 'BI Purch Quantity Incl Transfer';
            ToolTip = 'Specifies the value of the BI Purch Quantity Incl Transfer field.';
        }
        field(210; "BI Purch Cost Amt Incl CrMemo"; Decimal)
        {
            Caption = 'BI Purch Cost Amt Incl CrMemo';
            ToolTip = 'Specifies the value of the BI Purch Cost Amt Incl CrMemo field.';
        }
        field(211; "BI Purch Cost Amt Incl Trans"; Decimal)
        {
            Caption = 'BI Purch Cost Amt Incl Transfer';
            ToolTip = 'Specifies the value of the BI Purch Cost Amt Incl Transfer field.';
        }
        field(212; "BI Purch Gross Value Incl CrM"; Decimal)
        {
            Caption = 'BI Purch Gross Value Incl CrMemo';
            ToolTip = 'Specifies the value of the BI Purch Gross Value Incl CrMemo field.';
        }
        field(213; "BI Purch Gross Value Incl Tra"; Decimal)
        {
            Caption = 'BI Purch Gross Value Incl Transfer';
            ToolTip = 'Specifies the value of the BI Purch Gross Value Incl Transfer field.';
        }
        field(214; "BI Purch Margin Sale Incl CrM"; Decimal)
        {
            Caption = 'BI Purch Margin Sale Incl CrM';
            ToolTip = 'Specifies the value of the BI Purch Margin Sale Incl CrM field.';
        }
        field(215; "BI Purch Margin Sale Incl Tra"; Decimal)
        {
            Caption = 'BI Purch Margin Sale Incl Tra';
            ToolTip = 'Specifies the value of the BI Purch Margin Sale Incl Tra field.';
        }
        field(216; "BI Inventory Quantity"; Decimal)
        {
            Caption = 'BI Inventory Quantity';
            ToolTip = 'Specifies the value of the BI Inventory Quantity field.';
        }
        field(217; "BI Inventory Cost Amount"; Decimal)
        {
            Caption = 'BI Inventory Cost Amount';
            ToolTip = 'Specifies the value of the BI Inventory Cost Amount field.';
        }
        field(218; "BI Inventory Gross Amount"; Decimal)
        {
            Caption = 'BI Inventory Gross Amount';
            ToolTip = 'Specifies the value of the BI Inventory Gross Value field.';
        }
        field(219; "BI Inventory Margin Sale"; Decimal)
        {
            Caption = 'BI Inventory Margin Sale';
            ToolTip = 'Specifies the value of the BI Inventory Margin Sale field.';
        }
        field(220; "BI Disc Amt Gross Incl Deduce"; Decimal)
        {
            Caption = 'BI Disc Amt Gross Incl Deduce';
            ToolTip = 'Specifies the value of the BI Disc Amt Gross Incl Deduce field.';
        }
        field(221; "BI Deducer Amt Expected Rate"; Decimal)
        {
            Caption = 'BI Deducer Amt Expected Rate';
            ToolTip = 'Specifies the value of the BI Deducer Amt Expected Rate field.';
        }
        field(222; "BI Disc Amt Gross Rate"; Decimal)
        {
            Caption = 'BI Disc Amt Gross Rate';
            ToolTip = 'Specifies the value of the BI Disc Amt Gross Rate field.';
        }
        field(223; "BI Sale Gross Profit"; Decimal)
        {
            Caption = 'BI Sale Gross Profit';
            ToolTip = 'Specifies the value of the BI Gross Profit field.';
        }
        field(224; "BI Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'BI Sale Rate Cost Amount';
            ToolTip = 'Specifies the value of the BI Gross Profit Rate field.';
        }
        field(225; "BI LUG"; Decimal)
        {
            Caption = 'BI LUG';
            ToolTip = 'Specifies the value of the BI LUG field.';
        }
        field(226; "BI Order Quantity"; Decimal)
        {
            Caption = 'BI Order Quantity';
            ToolTip = 'Specifies the value of the BI Order Quantity field.';
        }
        field(227; "BI Order Cost Amount"; Decimal)
        {
            Caption = 'BI Order Cost Amount';
            ToolTip = 'Specifies the value of the BI Order Cost Amount field.';
        }
        field(228; "BI Order Gross Amount"; Decimal)
        {
            Caption = 'BI Order Gross Amount';
            ToolTip = 'Specifies the value of the BI Order Gross Value field.';
        }
        field(229; "BI Order Margin Sale"; Decimal)
        {
            Caption = 'BI Order Margin Sale';
            ToolTip = 'Specifies the value of the BI Order Margin Sale field.';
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