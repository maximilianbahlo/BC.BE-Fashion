/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407619 "BET FN Results Short Term Pft"
{
    Caption = 'Results Short Term Profit';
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
        field(100; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(101; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(102; "Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Realized Amount Gross';
        }
        field(103; "Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Cost Value';
        }
        field(104; "Disc Amount Gross incl Deducer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Disc. Amount Gross incl. Deducer';
        }
        field(105; "Sale Disc Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Disc. Amount Gross';
        }
        field(106; "Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Margin Sales';
        }
        field(107; "Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Gross Profit';
        }
        field(108; "Purch Cost Amount incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Cost Amount incl. CrMemo';
        }
        field(109; "Purch Margin Sales incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Margin Sales incl. CrMemo';
        }
        field(110; "Closing Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Cost Amount';
        }
        field(111; "Inventory Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Margin Sales';
        }
        field(112; "Purch Order Amt LCY Outstand"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch Order Amt LCY Outstand';
        }
        field(113; "Purch Order Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch Order Margin Sales';
        }
        field(114; "Sales LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales LUG';
        }
        field(115; "Sale Average Gross Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Average Gross Price';
        }
        field(116; "Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Rate Cost Amount';
        }
        field(117; "Year Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Year';
        }
        field(118; "Month Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Month';
        }
        field(200; "PY Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Start Date';
        }
        field(201; "PY End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'PY End Date';
        }
        field(202; "PY Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Realized Amount Gross';
        }
        field(203; "PY Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Cost Value';
        }
        field(204; "PY Disc Amt Gross incl Deducer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Disc. Amount Gross incl. Deducer';
        }
        field(205; "PY Sale Disc Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Disc. Amount Gross';
        }
        field(206; "PY Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Margin Sales';
        }
        field(207; "PY Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Gross Profit';
        }
        field(208; "PY Purch Cost Amt incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Cost Amount incl. CrMemo';
        }
        field(209; "PY Purch Marg Sls incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Margin Sales incl. CrMemo';
        }
        field(210; "PY Closing Inventory Cost Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Cost Amount';
        }
        field(211; "PY Inventory Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Inventory Margin Sales';
        }
        field(214; "PY Sales LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sales LUG';
        }
        field(215; "PY Sale Average Gross Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Average Gross Price';
        }
        field(216; "PY Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Rate Cost Amount';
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