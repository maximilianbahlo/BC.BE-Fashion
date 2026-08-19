/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407611 "BET FN Results Brf Info By Mth"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Results Brief Info by Months';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "BET FN Results Brf Info By Mth" = R;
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
        field(100; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(101; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(102; "Sale Quantity"; Decimal)
        {
            Caption = 'Sale Quantity';
        }
        field(103; "Sale Cost Amount"; Decimal)
        {
            Caption = 'Sale Cost Value';
        }
        field(104; "Sale Realized Amount Gross"; Decimal)
        {
            Caption = 'Sale Realized Amount Gross';
        }
        field(105; "Sale Margin Sales"; Decimal)
        {
            Caption = 'Sale Margin Sales';
        }
        field(106; "Sale Quantity %LP"; Decimal)
        {
            Caption = 'Sale Quantity %LP';
        }
        field(107; "Sale Gross Amount %LP"; Decimal)
        {
            Caption = 'Sale Gross Amount %LP';
        }
        field(108; "Purch Quantity incl CrMemo"; Decimal)
        {
            Caption = 'Purch. Quantity incl. CrMemo';
        }
        field(109; "Purch Cost Amount incl CrMemo"; Decimal)
        {
            Caption = 'Purch. Cost Amount incl. CrMemo';
        }
        field(110; "Purch Sale Amount incl CrMemo"; Decimal)
        {
            Caption = 'Purch. Sale Amount incl. CrMemo';
        }
        field(111; "Purch Margin Sales incl CrMemo"; Decimal)
        {
            Caption = 'Purch. Margin Sales incl. CrMemo';
        }
        field(112; "Purch Cost Amt %LP incl CrMemo"; Decimal)
        {
            Caption = 'Purch. Cost Amt. %LP incl. CrMemo';
        }
        field(113; "Closing Inventory Quantity"; Decimal)
        {
            Caption = 'Closing Inventory Quantity';
        }
        field(114; "Closing Inventory Cost Amount"; Decimal)
        {
            Caption = 'Closing Inventory Cost Amount';
        }
        field(115; "Closing Inventory Sale Amount"; Decimal)
        {
            Caption = 'Closing Inventory Sale Amount';
        }
        field(116; "Inventory Margin Sales"; Decimal)
        {
            Caption = 'Inventory Margin Sales';
        }
        field(117; "Closing Inv Sale Amount %LP"; Decimal)
        {
            Caption = 'Closing Inv. Sale Amount %LP';
        }
        field(118; "Disc Amount Gross incl Deducer"; Decimal)
        {
            Caption = 'Disc. Amount Gross incl. Deducer';
        }
        field(119; "Deducer Amount Expected Rate"; Decimal)
        {
            Caption = 'Deducer Amount Expected Rate';
        }
        field(120; "Sale Disc Amount Gross Rate"; Decimal)
        {
            Caption = 'Sale Disc. Amount Gross Rate';
        }
        field(121; "Sale Gross Profit"; Decimal)
        {
            Caption = 'Sale Gross Profit';
        }
        field(122; "Sale Gross Profit %LP"; Decimal)
        {
            Caption = 'Sale Gross Profit %LP';
        }
        field(123; "Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'Sale Rate Cost Amount';
        }
        field(124; LUG; Decimal)
        {
            Caption = 'LUG';
        }
        field(125; "Year Description"; Text[30])
        {
            Caption = 'Year';
        }
        field(126; "Month Description"; Text[30])
        {
            Caption = 'Month';
        }
        field(200; "PY Start Date"; Date)
        {
            Caption = 'PY Start Date';
        }
        field(201; "PY End Date"; Date)
        {
            Caption = 'PY End Date';
        }
        field(202; "PY Sale Quantity"; Decimal)
        {
            Caption = 'PY Sale Quantity';
        }
        field(203; "PY Sale Cost Amount"; Decimal)
        {
            Caption = 'PY Sale Cost Value';
        }
        field(204; "PY Sale Realized Amount Gross"; Decimal)
        {
            Caption = 'PY Sale Realized Amount Gross';
        }
        field(205; "PY Sale Margin Sales"; Decimal)
        {
            Caption = 'PY Sale Margin Sales';
        }
        field(208; "PY Purch Quantity incl CrMemo"; Decimal)
        {
            Caption = 'PY Purch. Quantity incl. CrMemo';
        }
        field(209; "PY Purch Cost Amt incl CrMemo"; Decimal)
        {
            Caption = 'PY Purch. Cost Amount incl. CrMemo';
        }
        field(210; "PY Purch Sale Amt incl CrMemo"; Decimal)
        {
            Caption = 'PY Purch. Sale Amount incl. CrMemo';
        }
        field(211; "PY Purch Marg Sls incl CrMemo"; Decimal)
        {
            Caption = 'PY Purch. Margin Sales incl. CrMemo';
        }
        field(213; "PY Closing Inventory Quantity"; Decimal)
        {
            Caption = 'PY Closing Inventory Quantity';
        }
        field(214; "PY Closing Inventory Cost Amt"; Decimal)
        {
            Caption = 'PY Closing Inventory Cost Amount';
        }
        field(215; "PY Closing Inventory Sale Amt"; Decimal)
        {
            Caption = 'PY Closing Inventory Sale Amount';
        }
        field(216; "PY Inventory Margin Sales"; Decimal)
        {
            Caption = 'PY Inventory Margin Sales';
        }
        field(218; "PY Disc Amt Gross incl Deducer"; Decimal)
        {
            Caption = 'PY Disc. Amount Gross incl. Deducer';
        }
        field(219; "PY Deducer Amt Expected Rate"; Decimal)
        {
            Caption = 'PY Deducer Amount Expected Rate';
        }
        field(220; "PY Sale Disc Amount Gross Rate"; Decimal)
        {
            Caption = 'PY Sale Disc. Amount Gross Rate';
        }
        field(221; "PY Sale Gross Profit"; Decimal)
        {
            Caption = 'PY Sale Gross Profit';
        }
        field(223; "PY Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'PY Sale Rate Cost Amount';
        }
        field(224; "PY LUG"; Decimal)
        {
            Caption = 'PY LUG';
        }
        field(225; "PY Year Description"; Text[30])
        {
            Caption = 'PY Year Description';
        }
        field(226; "PY Month Description"; Text[30])
        {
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