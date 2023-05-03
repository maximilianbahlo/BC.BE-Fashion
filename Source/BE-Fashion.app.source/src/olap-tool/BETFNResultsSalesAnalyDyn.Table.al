/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407615 "BET FN Results Sales Analy Dyn"
{
    Caption = 'Results Sales Analysis Dynamic';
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
        field(3; "No."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(4; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(100; "Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Quantity';
        }
        field(101; "Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Realized Amount Gross';
        }
        field(102; "Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Gross Profit';
        }
        field(103; "Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Margin Sales';
        }
        field(104; "Closing Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Quantity';
        }
        field(105; "Closing Inventory Sale Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Sale Amount';
        }
        field(106; "Purch Quantity incl Transfer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Quantity incl. Transfer';
        }
        field(107; "Purch Order Quantity Outstand"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Quantity Outstand';
        }
        field(108; "Purch Order Sale Amt LCY Outst"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Sale Amt. LCY Outst.';
        }
        field(109; "Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Rate Cost Amount';
        }
        field(110; LUG; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'LUG';
        }
        field(200; "Total Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sale Quantity';
        }
        field(201; "Total Sale Realized Amt Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sale Realized Amount Gross';
        }
        field(202; "Total Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sale Gross Profit';
        }
        field(203; "Total Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sale Margin Sales';
        }
        field(204; "Total Closing Inv Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Closing Inventory Quantity';
        }
        field(205; "Total Closing Inv Sale Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Closing Inventory Sale Amount';
        }
        field(206; "Total Purch Qty incl Transfer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Purch. Quantity incl. Transfer';
        }
        field(207; "Total Purch Order Qty Out"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Purch. Order Quantity Outstand';
        }
        field(208; "Total Purch Order Sale Amt Out"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Purch. Order Sale Amt. LCY Outst.';
        }
        field(209; "Total Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sale Rate Cost Amount';
        }
        field(210; "Total LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total LUG';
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