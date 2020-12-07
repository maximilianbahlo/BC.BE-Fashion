/// <summary>
/// [scenario]
/// Modules: 
/// </summary>
table 5138656 "BET FN Scenario"
{
    Caption = 'Scenario';

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
            Description = 'nur ein Szenario kann aktiv sein';
        }
        field(10; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';

            trigger OnValidate()
            begin
                "Start Date" := CalcDate('<-CM>', "Start Date");
                InsertDateLine();
            end;
        }
        field(11; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';

            trigger OnValidate()
            begin
                "End Date" := CalcDate('<+CM>', "End Date");
                InsertDateLine();
            end;
        }
        field(60; "Real. Sal. Am. per Year"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Real. Sal. Am. per Year';

            trigger OnValidate()
            begin
                CalcValues();
            end;
        }
        field(61; "Opening Stock"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Opening Stock';

            trigger OnValidate()
            begin
                CalcValues();
            end;
        }
        field(62; Deduction; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Deduction';

            trigger OnValidate()
            begin
                CalcValues();
            end;
        }
        field(63; "Purchase Value Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Value Gross';
        }
        field(64; "Closing Stock"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Stock';

            trigger OnValidate()
            begin
                CalcValues();
            end;
        }
        field(65; "Closing Stock Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Closing Stock Rate';

            trigger OnValidate()
            begin
                "Closing Stock" := "Real. Sal. Am. per Year" / 100 * "Closing Stock Rate";
                CalcValues();
            end;
        }
        field(66; Discount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount';

            trigger OnValidate()
            begin
                CalcValues();
            end;
        }
        field(70; "Calculation (act.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation';
        }
        field(71; "Calculation (WR)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation (WR)';
            Description = 'BEDAV LINK 110331: notwendig für Bestände';
        }
        field(100; Fluctuation; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Fluctuation';
            Description = 'Abweichung in %';
        }
        field(101; "Purch. Val. in Purch. Order %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Val. in Purch. Order %';
            Description = '%-Anteil des gesamten Jahres-EK-WE, der z.Zt. in Bestellungen steckt';
        }
        field(102; "VAT %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'MwSt. %';
            Description = 'BEDAV LINK 120502';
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
    var
        ScenarioDimension_LT: Record "BET FN Scenario Dimension";
        ScenarioDimLine_LT: Record "BET FN Scenario Dimension Line";
    begin
        ScenarioDimension_LT.Reset();
        ScenarioDimension_LT.SetRange("Scenario Code", Code);
        ScenarioDimension_LT.DeleteAll();

        ScenarioDimLine_LT.Reset();
        ScenarioDimLine_LT.SetRange("Scenario Code", Code);
        ScenarioDimLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if Code = '' then
            exit;
    end;

    [Scope('OnPrem')]
    procedure InsertDateLine()
    var
        ScenarioDimension_LT: Record "BET FN Scenario Dimension";
        ScenarioDimLine_LT: Record "BET FN Scenario Dimension Line";
        Date_LT: Record Date;
        ScenarioMgmt_LC: Codeunit "BET FN Scenario Mgt";
        DateText_L: Text[30];
        SortingNo_L: Integer;
    begin
        if ("Start Date" <> 0D) and
           ("End Date" <> 0D) and
           ("Start Date" < "End Date") then begin
            //### Dimension Datum (Monat) erstellen:
            ScenarioDimension_LT.Reset();
            ScenarioDimension_LT.SetRange("Scenario Code", Code);
            ScenarioDimension_LT.SetRange(Dateline, true);
            if ScenarioDimension_LT.IsEmpty() then begin
                ScenarioDimension_LT.Init();
                ScenarioDimension_LT."Scenario Code" := Code;
                ScenarioDimension_LT.Dateline := true;
                ScenarioDimension_LT.Code := 'DATUM';
                ScenarioDimension_LT.Description := 'Monate';
                ScenarioDimension_LT.Insert();
            end else begin
                //### Dimension Datum/Monat existiert bereits; bei Änderung der Monate:
                ScenarioDimLine_LT.Reset();
                ScenarioDimLine_LT.SetRange("Scenario Code", Code);
                ScenarioDimLine_LT.SetRange("Dimension Code", 'DATUM');
                ScenarioDimLine_LT.DeleteAll();
            end;

            //### zugehörige Dimensionszeilen (einzelne Monate) erstellen:
            ScenarioDimLine_LT.Init();
            ScenarioDimLine_LT."Scenario Code" := Code;
            ScenarioDimLine_LT."Dimension Code" := 'DATUM';
            Date_LT.Reset();
            Date_LT.SetRange("Period Type", Date_LT."Period Type"::Month);
            Date_LT.SetRange("Period Start", "Start Date", "End Date");
            if Date_LT.Find('-') then begin
                SortingNo_L := 0;
                repeat
                    SortingNo_L += 1;
                    DateText_L := Date_LT."Period Name" + ' ' + Format(Date2DMY(Date_LT."Period Start", 3));
                    ScenarioDimLine_LT.Code := Format(Date_LT."Period Start");
                    ScenarioDimLine_LT.Description := DateText_L;
                    ScenarioDimLine_LT.Active := true;

                    //### Vorbelegung der einzelnen Monate mit Gewichtung:
                    ScenarioDimLine_LT.Weight := ScenarioMgmt_LC.InitPercentPerMonthFSE(Date_LT."Period No.");
                    ScenarioDimLine_LT.Percentage := ScenarioDimLine_LT.Weight;

                    ScenarioDimLine_LT."Sorting No." := SortingNo_L;
                    ScenarioDimLine_LT.Insert();
                until Date_LT.Next() = 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcValues()
    begin
        if "Real. Sal. Am. per Year" <> 0 then
            "Closing Stock Rate" := "Closing Stock" / "Real. Sal. Am. per Year" * 100
        else
            "Closing Stock Rate" := 0;

        //### Wareneinsatz aus AB, Umsatz, Abschrift und EB ermitteln:
        // WE := EB - AB + U + A
        "Purchase Value Gross" := "Closing Stock" - "Opening Stock" + "Real. Sal. Am. per Year" + Deduction + Discount;
    end;
}

