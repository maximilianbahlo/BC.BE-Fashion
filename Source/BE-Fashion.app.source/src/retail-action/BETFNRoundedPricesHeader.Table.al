/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
table 5079235 "BET FN Rounded Prices Header"
{
    Caption = 'Rounded Prices Header';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Rounded Prices List";
    LookupPageID = "BET FN Rounded Prices List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';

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
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(4; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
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
        Currency_GT: Record Currency;
        RoundedPricesLine_GT: Record "BET FN Rounded Prices Line";

    procedure GetRoundedPrice(RPCode_P: Code[10]; CalcPrice_P: Decimal) RoundedPriceChosed: Decimal
    var
        RoundedPricesLine_LT: Record "BET FN Rounded Prices Line";
        RoundedPricesHeader_LT: Record "BET FN Rounded Prices Header";
    begin
        RoundedPricesHeader_LT.Get(RPCode_P);
        RoundedPricesLine_LT.SetCurrentKey("Rounded Price Code", "Price To");
        RoundedPricesLine_LT.SetRange("Rounded Price Code", RPCode_P);
        RoundedPricesLine_LT.SetFilter("Price To", '>=%1', CalcPrice_P);
        if RoundedPricesLine_LT.Find('-') then
            RoundedPriceChosed := RoundedPricesLine_LT."Price On Label"
        else
            RoundedPriceChosed := CalcPrice_P;
    end;
}

