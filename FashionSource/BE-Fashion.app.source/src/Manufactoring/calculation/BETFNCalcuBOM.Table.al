/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138670 "BET FN Calcu BOM"
{

    Caption = 'Calculation BOM';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Accessory" = r,
                      tabledata "BET FN Calculation Header" = r,
                      tabledata "BET FN Material" = r,
                      tabledata "BET FN Calcu BOM" = rm,
                      tabledata "Currency Exchange Rate" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,Item,Item Category,Text,Material,Work,Accessories';
            OptionMembers = " ",Item,"Item Category",Text,Material,Work,Accessories;
            ToolTip = 'Specifies the Type.';
        }
        field(4; "Component No."; Code[20])
        {
            Caption = 'Type No.';
            TableRelation = if (Type = const(Item)) Item
            else
            if (Type = const("Item Category")) "Item Category" where("BET FN Ingredient" = const(true))
            else
            if (Type = const(Material)) "BET FN Material".Code
            else
            if (Type = const(Accessories)) "BET FN Accessory";
            ToolTip = 'Specifies the Component No.';
            trigger OnValidate()
            var
                Accessoires_LT: Record "BET FN Accessory";
                Material_LT: Record "BET FN Material";
                Item_LT: Record Item;
                ItemCategory_LT: Record "Item Category";
            begin
                case Type of
                    Type::Item:

                        if "Component No." <> '' then begin
                            Item_LT.Get("Component No.");
                            Description := Item_LT.Description;
                            "Unit of Measure" := Item_LT."Base Unit of Measure";
                        end else begin
                            Description := '';
                            "Unit of Measure" := '';
                        end;
                    Type::"Item Category":

                        if "Component No." <> '' then begin
                            ItemCategory_LT.Get("Component No.");
                            Description := ItemCategory_LT.Description;
                        end else
                            Description := '';
                    Type::Material:

                        if "Component No." <> '' then begin
                            Material_LT.Get(CopyStr("Component No.", 1, MaxStrLen(Material_LT.Code)));
                            Description := Material_LT.Description;
                        end else
                            Description := '';
                    Type::Accessories:

                        if "Component No." <> '' then begin
                            Accessoires_LT.Get(CopyStr("Component No.", 1, MaxStrLen(Accessoires_LT.Code)));
                            Description := Accessoires_LT.Description;
                        end else
                            Description := '';
                end;
            end;
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure";
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(9; "Using 1"; Decimal)
        {
            Caption = 'Using 1';
            ToolTip = 'Specifies the Using 1.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(10; "Price 1"; Decimal)
        {
            Caption = 'Price 1';
            ToolTip = 'Specifies the Price 1.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(11; Currency; Code[10])
        {
            Caption = 'Currency';
            ToolTip = 'Specifies the Currency.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(12; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            ToolTip = 'Specifies the Currency Factor.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(13; "Amount 1"; Decimal)
        {
            Caption = 'Amount 1';
            ToolTip = 'Specifies the Amount 1.';
        }
        field(14; "Amount (LCY) 1"; Decimal)
        {
            Caption = 'Amount (LCY) 1';
            ToolTip = 'Specifies the Amount (LCY) 1.';
        }
        field(15; "Using 2"; Decimal)
        {
            Caption = 'Using 2';
            ToolTip = 'Specifies the Using 2.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(16; "Price 2"; Decimal)
        {
            Caption = 'Price 2';
            ToolTip = 'Specifies the Price 2.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(17; "Amount 2"; Decimal)
        {
            Caption = 'Amount 2';
            ToolTip = 'Specifies the Amount 2.';
        }
        field(18; "Amount (LCY) 2"; Decimal)
        {
            Caption = 'Amount (LCY) 2';
            ToolTip = 'Specifies the Amount (LCY) 2.';
        }
        field(19; "Using 3"; Decimal)
        {
            Caption = 'Using 3';
            ToolTip = 'Specifies the Using 3.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(20; "Price 3"; Decimal)
        {
            Caption = 'Price 3';
            ToolTip = 'Specifies the Price 3.';
            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(21; "Amount 3"; Decimal)
        {
            Caption = 'Amount 3';
            ToolTip = 'Specifies the Amount 3.';
        }
        field(22; "Amount (LCY) 3"; Decimal)
        {
            Caption = 'Amount (LCY) 3';
            ToolTip = 'Specifies the Amount (LCY) 3.';
        }
        field(23; "Using 4"; Decimal)
        {
            Caption = 'Using 4';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(24; "Price 4"; Decimal)
        {
            Caption = 'Price 4';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(25; "Amount 4"; Decimal)
        {
            Caption = 'Amount 4';
        }
        field(26; "Amount (LCY) 4"; Decimal)
        {
            Caption = 'Amount (LCY) 4';
        }
        field(27; "Using 5"; Decimal)
        {
            Caption = 'Using 5';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(28; "Price 5"; Decimal)
        {
            Caption = 'Price 5';

            trigger OnValidate()
            begin
                CalculateAmount(Rec);
                WriteAmountToCalcLine();
            end;
        }
        field(29; "Amount 5"; Decimal)
        {
            Caption = 'Amount 5';
        }
        field(30; "Amount (LCY) 5"; Decimal)
        {
            Caption = 'Amount (LCY) 5';
        }
    }

    keys
    {
        key(Key1; "No.", "Line No.")
        {
            Clustered = true;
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

