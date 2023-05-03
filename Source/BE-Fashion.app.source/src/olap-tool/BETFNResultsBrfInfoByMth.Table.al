/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407611 "BET FN Results Brf Info By Mth"
{
    // BEDAV CLI 18.08.15 Felder 124, 125, 224, 225 hinzugefügt

    Caption = 'Results Brief Info by Months';
    DataClassification = CustomerContent;
    Permissions =
        tabledata "BET FN Results Brf Info By Mth" = R;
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
        field(102; "Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Quantity';
        }
        field(103; "Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Cost Value';
        }
        field(104; "Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Realized Amount Gross';
        }
        field(105; "Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Margin Sales';
        }
        field(106; "Sale Quantity %LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Quantity %LP';
        }
        field(107; "Sale Gross Amount %LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Gross Amount %LP';
        }
        field(108; "Purch Quantity incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Quantity incl. CrMemo';
        }
        field(109; "Purch Cost Amount incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Cost Amount incl. CrMemo';
        }
        field(110; "Purch Sale Amount incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Sale Amount incl. CrMemo';
        }
        field(111; "Purch Margin Sales incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Margin Sales incl. CrMemo';
        }
        field(112; "Purch Cost Amt %LP incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Cost Amt. %LP incl. CrMemo';
        }
        field(113; "Closing Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Quantity';
        }
        field(114; "Closing Inventory Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Cost Amount';
        }
        field(115; "Closing Inventory Sale Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inventory Sale Amount';
        }
        field(116; "Inventory Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Margin Sales';
        }
        field(117; "Closing Inv Sale Amount %LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Inv. Sale Amount %LP';
        }
        field(118; "Disc Amount Gross incl Deducer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Disc. Amount Gross incl. Deducer';
        }
        field(119; "Deducer Amount Expected Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Deducer Amount Expected Rate';
        }
        field(120; "Sale Disc Amount Gross Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Disc. Amount Gross Rate';
        }
        field(121; "Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Gross Profit';
        }
        field(122; "Sale Gross Profit %LP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Gross Profit %LP';
        }
        field(123; "Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Rate Cost Amount';
        }
        field(124; LUG; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'LUG';
        }
        field(125; "Year Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Year';
        }
        field(126; "Month Description"; Text[30])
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
        field(202; "PY Sale Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Quantity';
        }
        field(203; "PY Sale Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Cost Value';
        }
        field(204; "PY Sale Realized Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Realized Amount Gross';
        }
        field(205; "PY Sale Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Margin Sales';
        }
        field(208; "PY Purch Quantity incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Quantity incl. CrMemo';
        }
        field(209; "PY Purch Cost Amt incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Cost Amount incl. CrMemo';
        }
        field(210; "PY Purch Sale Amt incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Sale Amount incl. CrMemo';
        }
        field(211; "PY Purch Marg Sls incl CrMemo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Purch. Margin Sales incl. CrMemo';
        }
        field(213; "PY Closing Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Quantity';
        }
        field(214; "PY Closing Inventory Cost Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Cost Amount';
        }
        field(215; "PY Closing Inventory Sale Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Closing Inventory Sale Amount';
        }
        field(216; "PY Inventory Margin Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Inventory Margin Sales';
        }
        field(218; "PY Disc Amt Gross incl Deducer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Disc. Amount Gross incl. Deducer';
        }
        field(219; "PY Deducer Amt Expected Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Deducer Amount Expected Rate';
        }
        field(220; "PY Sale Disc Amount Gross Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Disc. Amount Gross Rate';
        }
        field(221; "PY Sale Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Gross Profit';
        }
        field(223; "PY Sale Rate Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY Sale Rate Cost Amount';
        }
        field(224; "PY LUG"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'PY LUG';
        }
        field(225; "PY Year Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'PY Year Description';
        }
        field(226; "PY Month Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'PY Month Description';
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

    trigger OnInsert()
    var
        OLAPResultsAnalysisMonth: Record "BET FN Results Brf Info By Mth";
    begin
        OLAPResultsAnalysisMonth.Reset();
        if not OLAPResultsAnalysisMonth.FindLast() then
            "Rec ID" := 1
        else
            "Rec ID" := OLAPResultsAnalysisMonth."Rec ID" + 1;
    end;
}