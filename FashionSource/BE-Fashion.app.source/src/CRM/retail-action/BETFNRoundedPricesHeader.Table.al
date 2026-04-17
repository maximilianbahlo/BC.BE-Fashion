/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
table 5079235 "BET FN Rounded Prices Header"
{
    Caption = 'Rounded Prices Header';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Rounded Prices List";
    LookupPageId = "BET FN Rounded Prices List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Rounded Prices Header" = r,
                      tabledata "BET FN Rounded Prices Line" = rd,
                      tabledata "Currency" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
            trigger OnValidate()
            begin
                if Code = '' then
                    Description := ''
                else
                    if Currency_GT.Get(Code) then
                        Description := Currency_GT.Description;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Date"; Date)
        {
            Caption = 'Date';
            ToolTip = 'Specifies the Date.';
        }
        field(4; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        RoundedPricesLine_GT.Reset();
        RoundedPricesLine_GT.SetRange("Rounded Price Code", Code);
        RoundedPricesLine_GT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        TestField(Code);
        Date := WorkDate();
    end;

    var
        RoundedPricesLine_GT: Record "BET FN Rounded Prices Line";
        Currency_GT: Record Currency;

    procedure GetRoundedPrice(RPCode_P: Code[10]; CalcPrice_P: Decimal) RoundedPriceChosed: Decimal
    var
        RoundedPricesHeader_LT: Record "BET FN Rounded Prices Header";
        RoundedPricesLine_LT: Record "BET FN Rounded Prices Line";
    begin
        RoundedPricesHeader_LT.Get(RPCode_P);
        RoundedPricesLine_LT.SetCurrentKey("Rounded Price Code", "Price To");
        RoundedPricesLine_LT.SetRange("Rounded Price Code", RPCode_P);
        RoundedPricesLine_LT.SetFilter("Price To", '>=%1', CalcPrice_P);
        if RoundedPricesLine_LT.FindFirst() then
            RoundedPriceChosed := RoundedPricesLine_LT."Price On Label"
        else
            RoundedPriceChosed := CalcPrice_P;
    end;
}

