/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
table 5079396 "BET FN Replenishment Header"
{
    // Fashion NOS
    // 
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 09.07.2019 #1323 Erweiterung Feld "No. Series" (Code10 > Code20)

    Caption = 'Replenishment Header';
    DrillDownPageID = "BET FN Replenishment List";
    LookupPageID = "BET FN Replenishment List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeriesMgt_LC: Codeunit NoSeriesManagement;
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_LT.Get();
                    NoSeriesMgt_LC.TestManual(FashionSetup_LT.Replenishments);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Turnover Time Calc. Formula"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Turnover Time Calc. Formula';
            DateFormula = true;

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);

                if "Turnover Time Calc. Formula" <> '' then begin
                    if CopyStr("Turnover Time Calc. Formula", 1, 1) <> '-' then
                        "Turnover Time Calc. Formula" := '-' + "Turnover Time Calc. Formula";

                    "Sales Datefilter Text" := Format(CalcDate("Turnover Time Calc. Formula", WorkDate())) + '..' + Format(WorkDate());
                end else
                    "Sales Datefilter Text" := '';
            end;
        }
        field(4; "Order Time Calc. Formula"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Time Calc. Formula';
            DateFormula = true;

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);

                if "Order Time Calc. Formula" <> '' then
                    "Purch. Order Datefilter Text" := '..' + Format(CalcDate("Order Time Calc. Formula", WorkDate()))
                else
                    "Purch. Order Datefilter Text" := '';
            end;
        }
        field(5; "Location Filter"; Code[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(6; "Delete after Processing"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete after Processing';
        }
        field(7; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order Date';
        }
        field(8; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(9; "Type of Replenishment"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Replenishment';
            OptionCaption = 'From Location,Create Purchase Order';
            OptionMembers = "From Location","Create Purchase Order";

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(10; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 09.07.2019 #1323';
        }
        field(11; "Create Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Date';
        }
        field(12; "Create Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Time';
        }
        field(13; "Create from User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Create from User ID';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(14; "Expected Receipt Date Order"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date Order';
        }
        field(15; "Purch. Order to Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order to Location';
            TableRelation = Location;
        }
        field(16; "Create Type of Purchase Order"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Create Type of Purchase Order';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(17; "Sales Datefilter Text"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Datefilter Text';
        }
        field(18; "Purch. Order Datefilter Text"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Datefilter Text';
        }
        field(19; "Documents Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Documents Created';

            trigger OnValidate()
            begin
                if "Documents Created" then begin
                    "Documents Created From User" := UserId();
                    "Documents Created Date" := WorkDate();
                    "Documents Created Time" := Time();
                end else begin
                    "Documents Created From User" := '';
                    "Documents Created Date" := 0D;
                    "Documents Created Time" := 0T;
                end;
            end;
        }
        field(20; "Documents Created From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Documents Created From User';
        }
        field(21; "Documents Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Documents Created Date';
        }
        field(22; "Documents Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Documents Created Time';
        }
        field(23; "Location Group Filter"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group Filter';
            TableRelation = "BET FN Location Group";

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
    begin
        ReplenishmentLine_LT.SetRange("Document No.", "No.");
        ReplenishmentLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            FashionSetup_LT.TestField(Replenishments);
            NoSeriesMgt_LC.InitSeries(FashionSetup_LT.Replenishments, xRec."No. Series", 0D, "No.", "No. Series");
        end;
        "Create Date" := WorkDate();
        "Create Time" := Time();
        "Create from User ID" := UserId();
    end;

    trigger OnModify()
    begin
        TestField("Documents Created", false);
    end;

    var
        ReplenishmentHeader_GT: Record "BET FN Replenishment Header";

    procedure AssistEdit(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        ReplenishmentHeader_GT := Rec;
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField(FashionSetup_LT.Replenishments);
        if NoSeriesMgt_LC.SelectSeries(FashionSetup_LT.Replenishments, ReplenishmentHeader_PT."No. Series",
           ReplenishmentHeader_GT."No. Series")
        then begin
            FashionSetup_LT.Get();
            FashionSetup_LT.TestField(FashionSetup_LT.Replenishments);
            NoSeriesMgt_LC.SetSeries(ReplenishmentHeader_GT."No.");
            Rec := ReplenishmentHeader_GT;
            exit(true);
        end;

    end;

    procedure CheckIfLinesExists(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; ThrowErrorIfLinesExists_P: Boolean): Boolean
    var
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
        LinesExistErr: Label 'Change not allowd, lines existing.';
    begin
        ReplenishmentLine_LT.Reset();
        ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
        if not ReplenishmentLine_LT.IsEmpty() and ThrowErrorIfLinesExists_P then
            Error(LinesExistErr);

        exit(not ReplenishmentLine_LT.IsEmpty());
    end;
}

