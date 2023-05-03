/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407617 "BET FN Results Brief Info Dyn"
{
    Caption = 'Results Brief Info Dynamic';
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
        field(3; "Vendor No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(5; "Item Category"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category';
        }
        field(6; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
        }
        field(7; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
        }
        field(8; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season';
        }
        field(9; Group; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Group';
        }
        field(10; Detail; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Detail';
        }
        field(100; "Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Quantity';
        }
        field(101; "Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Cost Value';
        }
        field(102; "Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Realized Amount Gross';
        }
        field(103; "Sale Disc Amount Gross Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Disc. Amount Gross Rate';
        }
        field(104; "Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Margin Sales';
        }
        field(105; "Sale Average Gross Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Average Gross Price';
        }
        field(106; "Purch Quantity incl Transfer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Quantity incl. Transfer';
        }
        field(107; "Purch Cost Amt incl Transfer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Cost Amount incl. Transfer';
        }
        field(108; "Purch Sale Amt incl Transfer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Sale Amount incl. Transfer';
        }
        field(109; "Purch Margin Sales incl Transf"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Margin Sales incl. Transfer';
        }
        field(110; "Closing Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Quantity';
        }
        field(111; "Closing Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Cost Amount';
        }
        field(112; "Closing Inventory Sale Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Sale Amount';
        }
        field(113; "Inventory Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Margin Sales';
        }
        field(114; "Purch Order Quantity Outstand"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch Order Quantity Outstand';
        }
        field(115; "Purch Order Amt LCY Outstand"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch Order Amt LCY Outstand';
        }
        field(116; "Purch Order Sale Amt LCY Outst"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch Order Sale Amt LCY Outst';
        }
        field(117; "Purch Order Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch Order Margin Sales';
        }
        field(118; "Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Gross Profit';
        }
        field(119; "Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Rate Cost Amount';
        }
        field(120; LUG; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'LUG';
        }
        field(200; "PY Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Quantity';
        }
        field(201; "PY Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Cost Value';
        }
        field(202; "PY Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Realized Amount Gross';
        }
        field(203; "PY Sale Disc Amount Gross Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Disc. Amount Gross Rate';
        }
        field(204; "PY Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Margin Sales';
        }
        field(205; "PY Sale Average Gross Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Average Gross Price';
        }
        field(206; "PY Purch Quantity incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Quantity incl. Transfer';
        }
        field(207; "PY Purch Cost Amt incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Cost Amount incl. Transfer';
        }
        field(208; "PY Purch Sale Amt incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Sale Amount incl. Transfer';
        }
        field(209; "PY Purch Marg Sales incl Trans"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Margin Sales incl. Transfer';
        }
        field(210; "PY Closing Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Quantity';
        }
        field(211; "PY Closing Inventory Cost Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Cost Amount';
        }
        field(212; "PY Closing Inventory Sale Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Sale Amount';
        }
        field(213; "PY Inventory Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Inventory Margin Sales';
        }
        field(218; "PY Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Gross Profit';
        }
        field(219; "PY Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Rate Cost Amount';
        }
        field(220; "PY LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY LUG';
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