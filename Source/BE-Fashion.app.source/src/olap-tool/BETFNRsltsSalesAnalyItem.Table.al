/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407613 "BET FN Rslts Sales Analy Item"
{
    // BEDAV CLI 18.08.15 Felder 114, 115, 214, 215 hinzugefügt
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'Results Sales Analysis Artikel';
    DataClassification = CustomerContent;
    Permissions =
        tabledata "BET FN Rslts Sales Analy Item" = R;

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
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
        }
        field(6; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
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
        field(105; "Sale Gross Amount %LP"; Decimal)
        {
            Caption = 'Sale Gross Amount %LP';
        }
        field(107; "Closing Inventory Quantity"; Decimal)
        {
            Caption = 'Closing Inventory Quantity';
        }
        field(108; "Closing Inventory Cost Amount"; Decimal)
        {
            Caption = 'Closing Inventory Cost Amount';
        }
        field(109; "Closing Inventory Sale Amount"; Decimal)
        {
            Caption = 'Closing Inventory Sale Amount';
        }
        field(110; "Closing Inv Sale Amount %LP"; Decimal)
        {
            Caption = 'Closing Inv. Sale Amount %LP';
        }
        field(111; "Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'Sale Rate Cost Amount';
        }
        field(112; "Sale Margin Sales"; Decimal)
        {
            Caption = 'Sale Margin Sales';
        }
        field(113; LUG; Decimal)
        {
            Caption = 'LUG';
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
        field(207; "PY Closing Inventory Quantity"; Decimal)
        {
            Caption = 'PY Closing Inventory Quantity';
        }
        field(208; "PY Closing Inventory Cost Amt"; Decimal)
        {
            Caption = 'PY Closing Inventory Cost Amount';
        }
        field(209; "PY Closing Inventory Sale Amt"; Decimal)
        {
            Caption = 'PY Closing Inventory Sale Amount';
        }
        field(211; "PY Sale Rate Cost Amount"; Decimal)
        {
            Caption = 'PY Sale Rate Cost Amount';
        }
        field(212; "PY Sale Margin Sales"; Decimal)
        {
            Caption = 'PY Sale Margin Sales';
        }
        field(213; "PY LUG"; Decimal)
        {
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

    trigger OnInsert()
    var
        OLAPResultsTop10: Record "BET FN Rslts Sales Analy Item";
    begin
        OLAPResultsTop10.Reset();
        if not OLAPResultsTop10.FindLast() then
            "Rec ID" := 1
        else
            "Rec ID" := OLAPResultsTop10."Rec ID" + 1;
    end;
}