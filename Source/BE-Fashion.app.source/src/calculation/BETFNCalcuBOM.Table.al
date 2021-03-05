/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138670 "BET FN Calcu BOM"
{
    // BEDAV USC 22.07.15 Description: Text30 => Text50
    // beterna CLI 09.12.2018 - Feld 31 Product Group Code im Zuge Upgrade auf BC130 gelöscht

    Caption = 'Calculation BOM';

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = ' ,Item,Item Category,Text,Material,Work,Accessories';
            OptionMembers = " ",Item,"Item Category",Text,Material,Work,Accessories;
        }
        field(4; "Component No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Type No.';
            TableRelation = IF (Type = CONST(Item)) Item
            ELSE
            IF (Type = CONST("Item Category")) "Item Category" WHERE("BET FN Ingredient" = CONST(true))
            ELSE
            IF (Type = CONST(Material)) "BET FN Material".Code
            ELSE
            IF (Type = CONST(Accessories)) "BET FN Accessory";

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ItemCategory_LT: Record "Item Category";
                Material_LT: Record "BET FN Material";
                Accessoires_LT: Record "BET FN Accessory";
            begin
                case Type of
                    Type::Item:
                        begin
                            if "Component No." <> '' then begin
                                Item_LT.Get("Component No.");
                                Description := Item_LT.Description;
                                "Unit of Measure" := Item_LT."Base Unit of Measure";
                            end else begin
                                Description := '';
                                "Unit of Measure" := '';
                            end;
                        end;
                    Type::"Item Category":
                        begin
                            if "Component No." <> '' then begin
                                ItemCategory_LT.Get("Component No.");
                                Description := ItemCategory_LT.Description;
                            end else
                                Description := '';
                        end;
                    Type::Material:
                        begin
                            if "Component No." <> '' then begin
                                Material_LT.Get("Component No.");
                                Description := Material_LT.Description;
                            end else
                                Description := '';
                        end;
                    Type::Accessories:
                        begin
                            if "Component No." <> '' then begin
                                Accessoires_LT.Get("Component No.");
                                Description := Accessoires_LT.Description;
                            end else
                                Description := '';
                        end;
                end;
            end;
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(6; "Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure";
        }
        field(9; "Using 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Using 1';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(10; "Price 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price 1';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(11; Currency; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(12; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(13; "Amount 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount 1';
        }
        field(14; "Amount (LCY) 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) 1';
        }
        field(15; "Using 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Using 2';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(16; "Price 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price 2';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(17; "Amount 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount 2';
        }
        field(18; "Amount (LCY) 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) 2';
        }
        field(19; "Using 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Using 3';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(20; "Price 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price 3';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(21; "Amount 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount 3';
        }
        field(22; "Amount (LCY) 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) 3';
        }
        field(23; "Using 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Using 4';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(24; "Price 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price 4';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(25; "Amount 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount 4';
        }
        field(26; "Amount (LCY) 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) 4';
        }
        field(27; "Using 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Using 5';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(28; "Price 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price 5';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(29; "Amount 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount 5';
        }
        field(30; "Amount (LCY) 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) 5';
        }
    }

    keys
    {
        key(Key1; "No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = "Amount (LCY) 1", "Amount (LCY) 2", "Amount (LCY) 3", "Amount (LCY) 4", "Amount (LCY) 5";
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
        CalculationHeader_LT: Record "BET FN Calculation Header";
    begin
        if CalculationHeader_LT.Get("No.") then
            CalculationHeader_LT.TestField(Status, CalculationHeader_LT.Status::Preparation);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure CalculateAmount(CalculationBOM: Record "BET FN Calcu BOM")
    var
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        if (CalculationBOM.Currency <> '') and (CalculationBOM."Currency Factor" <> 0) then begin
            CalculationBOM."Amount (LCY) 1" := Round(CalculationBOM."Using 1" *
                     CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                 CalculationBOM.Currency,
                                                                 CalculationBOM."Price 1",
                                                                 CalculationBOM."Currency Factor"));

            CalculationBOM."Amount 1" := Round(CalculationBOM."Price 1" * CalculationBOM."Using 1");

            CalculationBOM."Amount (LCY) 2" := Round(CalculationBOM."Using 2" *
                     CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                 CalculationBOM.Currency,
                                                                 CalculationBOM."Price 2",
                                                                 CalculationBOM."Currency Factor"));
            CalculationBOM."Amount 2" := Round(CalculationBOM."Price 2" * CalculationBOM."Using 2");

            CalculationBOM."Amount (LCY) 3" := Round(CalculationBOM."Using 3" *
                     CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                 CalculationBOM.Currency,
                                                                 CalculationBOM."Price 3",
                                                                 CalculationBOM."Currency Factor"));
            CalculationBOM."Amount 3" := Round(CalculationBOM."Price 3" * CalculationBOM."Using 3");

            CalculationBOM."Amount (LCY) 4" := Round(CalculationBOM."Using 4" *
                     CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                 CalculationBOM.Currency,
                                                                 CalculationBOM."Price 4",
                                                                 CalculationBOM."Currency Factor"));
            CalculationBOM."Amount 4" := Round(CalculationBOM."Price 4" * CalculationBOM."Using 4");

            CalculationBOM."Amount (LCY) 5" := Round(CalculationBOM."Using 5" *
                     CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                 CalculationBOM.Currency,
                                                                 CalculationBOM."Price 5",
                                                                 CalculationBOM."Currency Factor"));
            CalculationBOM."Amount 5" := Round(CalculationBOM."Price 5" * CalculationBOM."Using 5");


        end else begin
            CalculationBOM."Amount (LCY) 1" := Round(CalculationBOM."Price 1" * CalculationBOM."Using 1");
            CalculationBOM."Amount 1" := 0;

            CalculationBOM."Amount (LCY) 2" := Round(CalculationBOM."Price 2" * CalculationBOM."Using 2");
            CalculationBOM."Amount 2" := 0;

            CalculationBOM."Amount (LCY) 3" := Round(CalculationBOM."Price 3" * CalculationBOM."Using 3");
            CalculationBOM."Amount 3" := 0;

            CalculationBOM."Amount (LCY) 4" := Round(CalculationBOM."Price 4" * CalculationBOM."Using 4");
            CalculationBOM."Amount 4" := 0;

            CalculationBOM."Amount (LCY) 5" := Round(CalculationBOM."Price 5" * CalculationBOM."Using 5");
            CalculationBOM."Amount 5" := 0;

        end;

        CalculationBOM.Modify();

        Rec.Get("No.", "Line No.");
    end;

    [Scope('OnPrem')]
    procedure WriteAmountToCalcLine()
    var
        CalculationHeader_LT: Record "BET FN Calculation Header";
        CalculationMgt_LC: Codeunit "BET FN Calculation Mgt";
    begin
        Clear(CalculationMgt_LC);
        CalculationHeader_LT.Get("No.");

        CalculationMgt_LC.TransferMatCostToLine(CalculationHeader_LT);
    end;
}

