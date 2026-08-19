/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407615 "BET FN Results Sales Analy Dyn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Caption = 'Results Sales Analysis Dynamic';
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
        field(3; "No."; Text[50])
        {
            Caption = 'No.';
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; Text; Text[50])
        {
            Caption = 'Text';
        }
        field(100; "Sale Quantity"; Decimal)
        {
            Caption = 'Sale Quantity';
        }
        field(101; "Sale Realized Amount Gross"; Decimal)
        {
            Caption = 'Sale Realized Amount Gross';
        }
        field(102; "Sale Gross Profit"; Decimal)
        {
            Caption = 'Sale Gross Profit';
        }
        field(103; "Sale Margin Sales"; Decimal)
        {
            Caption = 'Sale Margin Sales';
        }
        field(104; "Closing Inventory Quantity"; Decimal)
        {
            Caption = 'Closing Inventory Quantity';
        }
        field(105; "Closing Inventory Sale Amount"; Decimal)
        {
            Caption = 'Closing Inventory Sale Amount';
        }
        field(106; "Purch Quantity incl Transfer"; Decimal)
        {
            Caption = 'Purch. Quantity incl. Transfer';
        }
        field(107; "Purch Order Quantity Outstand"; Decimal)
        {
            Caption = 'Purch. Order Quantity Outstand';
        }
        field(108; "Purch Order Sale Amt LCY Outst"; Decimal)
        {
            Caption = 'Purch. Order Sale Amt. LCY Outst.';
        }
        field(109; "Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'Sale Rate Cost Amount';
        }
        field(110; LUG; Decimal)
        {
            Caption = 'LUG';
        }
        field(200; "Total Sale Quantity"; Decimal)
        {
            Caption = 'Total Sale Quantity';
        }
        field(201; "Total Sale Realized Amt Gross"; Decimal)
        {
            Caption = 'Total Sale Realized Amount Gross';
        }
        field(202; "Total Sale Gross Profit"; Decimal)
        {
            Caption = 'Total Sale Gross Profit';
        }
        field(203; "Total Sale Margin Sales"; Decimal)
        {
            Caption = 'Total Sale Margin Sales';
        }
        field(204; "Total Closing Inv Quantity"; Decimal)
        {
            Caption = 'Total Closing Inventory Quantity';
        }
        field(205; "Total Closing Inv Sale Amount"; Decimal)
        {
            Caption = 'Total Closing Inventory Sale Amount';
        }
        field(206; "Total Purch Qty incl Transfer"; Decimal)
        {
            Caption = 'Total Purch. Quantity incl. Transfer';
        }
        field(207; "Total Purch Order Qty Out"; Decimal)
        {
            Caption = 'Total Purch. Order Quantity Outstand';
        }
        field(208; "Total Purch Order Sale Amt Out"; Decimal)
        {
            Caption = 'Total Purch. Order Sale Amt. LCY Outst.';
        }
        field(209; "Total Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'Total Sale Rate Cost Amount';
        }
        field(210; "Total LUG"; Decimal)
        {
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