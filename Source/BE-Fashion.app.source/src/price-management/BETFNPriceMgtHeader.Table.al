/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079251 "BET FN Price Mgt Header"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 + 12.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV SF 26.03.15 Löschen Preisverwaltung Lagerorte
    // beterna TK 14.09.2017 #1003 Preisverwaltung beachtet Preisgruppen nicht
    // beterna FD 05.09.18  - Kopplung In-Season <> Preisverwaltung
    // beterna CLI 25.10.2018 - #1005: Textkonstante 5079205_G angepasst, Funktion ReductionDate-OnValidate angepasst
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 4 No. Series

    Caption = 'Price Management';
    DrillDownPageID = "BET FN Price Mgt List";
    LookupPageID = "BET FN Price Mgt List";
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
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_LT.Get();
                    NoSeriesMgmt_GC.TestManual(FashionSetup_LT."Retail Price Reductions");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Date';

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "BET FN Price Mgt Line";
                PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
                AllAttributesProtectedErr: Label 'The status of this price management is %1. Changes are not allowed.', Comment = '%1';
            begin
                if "Reduction Date" <> xRec."Reduction Date" then begin

                    if (Status <> Status::Open) and (Status <> Status::Processed) then
                        Error(AllAttributesProtectedErr, Status::Released);  // beterna CLI 25.10.2018

                    // Update price management lines
                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", "No.");
                    PriceManagementLine_LT.LockTable();
                    if not PriceManagementLine_LT.IsEmpty() then
                        PriceManagementLine_LT.ModifyAll("Reduction Date", "Reduction Date");

                    // Update price management detail lines
                    PriceMgtDetailLine_LT.Reset();
                    PriceMgtDetailLine_LT.SetRange("Document No.", "No.");
                    PriceMgtDetailLine_LT.LockTable();
                    if not PriceMgtDetailLine_LT.IsEmpty() then
                        PriceMgtDetailLine_LT.ModifyAll("Reduction Date", "Reduction Date");
                end;
            end;
        }
        field(4; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Expected Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Exp. Reduction Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Expected Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Reduction Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Expected Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Exp. Inventory Sales Value" WHERE("Document No." = FIELD("No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Inventory Sales Value" WHERE("Document No." = FIELD("No.")));
            Caption = 'Gross Sales Amount before Reduction';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Processed,Released';
            OptionMembers = Open,Processed,Released;
        }
        field(15; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
        }
        field(16; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(17; "Default Reduction %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Reduction %';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Default Reduction %" <> xRec."Default Reduction %" then
                    TestModStatus();
            end;
        }
        field(18; "Use Rounded Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Rounded Prices';

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "BET FN Price Mgt Line";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                TestModStatus();

                FashionSetup_LT.Get();
                if "Use Rounded Prices" then begin
                    if (FashionSetup_LT."Default Rounded Price Code" <> '') and
                       ("Rounded Price Code" = '') then
                        "Rounded Price Code" := FashionSetup_LT."Default Rounded Price Code";
                end else
                    "Rounded Price Code" := '';
                Modify();

                PriceManagementLine_LT.Reset();
                PriceManagementLine_LT.SetRange("Document No.", "No.");
                PriceManagementLine_LT.SetRange("Perform Reduction", true);
                if PriceManagementLine_LT.FindSet(true, false) then
                    repeat
                        PriceManagementLine_LT."Rounded Price Code" := "Rounded Price Code";
                        PriceManagementLine_LT.Validate("Use Rounded Prices Table", "Use Rounded Prices");
                        PriceManagementLine_LT.Modify();
                    until PriceManagementLine_LT.Next() = 0;
            end;
        }
        field(19; "Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            Description = 'beterna TK 14.09.2017 Default Customer Price Group -> Customer Price Group';
            TableRelation = "Customer Price Group";

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "BET FN Price Mgt Line";
                Item_LT: Record Item;
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                // beterna TK 14.09.2017 #1003 Preisverwaltung beachtet Preisgruppen nicht ...
                if xRec."Customer Price Group" <> Rec."Customer Price Group" then begin
                    TestModStatus();
                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", "No.");
                    if PriceManagementLine_LT.FindSet(true, false) then
                        repeat
                            PriceManagementLine_LT.Validate("Customer Price Group", Rec."Customer Price Group");
                            if PriceManagementLine_LT."Perform Reduction" then begin
                                Item_LT.Get(PriceManagementLine_LT."Item No.");
                                if PriceManagementLine_LT."Colour Code" <> '' then
                                    Item_LT.SetRange("BET FN Colour Filter", PriceManagementLine_LT."Colour Code");
                                PriceManagementMgt_LC.DeleteDetailLines(PriceManagementLine_LT);
                                PriceManagementMgt_LC.InsertDetailLines(PriceManagementLine_LT, Item_LT);
                            end;
                            PriceManagementLine_LT.Modify();
                        until PriceManagementLine_LT.Next() = 0;
                end;
                // ...beterna TK 14.09.2017 #1003
            end;
        }
        field(21; "From In-Season Controlling"; Boolean)
        {

            Caption = 'From In-Season Controlling';
            DataClassification = CustomerContent;
        }
        field(30; "Expected Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Expected Quantity" WHERE("Document No." = FIELD("No.")));
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407700; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(5407701; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5407702; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(5407703; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(5407704; "Source Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Entry No.';
        }
        field(5407705; "Rounded Price Code"; Code[10])
        {
            Caption = 'Rounded Price Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Rounded Prices Header".Code;

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "BET FN Price Mgt Line";
            begin
                // beterna TK 24.05.2020 #1326 B1060 Eckpreiscode wird nicht unterst´Š¢tzt ...
                PriceManagementLine_LT.Reset();
                PriceManagementLine_LT.SetRange("Document No.", "No.");
                if not PriceManagementLine_LT.IsEmpty() then
                    PriceManagementLine_LT.ModifyAll("Rounded Price Code", "Rounded Price Code");
                RecalculateLines(Rec, xRec."Rounded Price Code", Rec."Rounded Price Code");
                // ... Ende
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; Status)
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        PriceManagementLocation_LT: Record "BET FN Price Mgt Location";
    begin
        TestModStatus();

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", "No.");
        PriceManagementLine_LT.DeleteAll(true);

        PriceManagementLocation_LT.Reset();
        PriceManagementLocation_LT.SetRange("Document No.", "No.");
        PriceManagementLocation_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            FashionSetup_LT.TestField("Retail Price Reductions");
            NoSeriesMgmt_GC.InitSeries(FashionSetup_LT."Retail Price Reductions", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Reduction Date" := WorkDate() + 1;
        "Created by User" := UserId();
        "Creation Date" := WorkDate();

        if FashionSetup_LT."Retail Price Group" <> '' then
            "Customer Price Group" := FashionSetup_LT."Retail Price Group";
    end;

    trigger OnModify()
    begin
        TestModStatus();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var

        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(PriceManagement_PT: Record "BET FN Price Mgt Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Retail Price Reductions");
        if NoSeriesManagement_LC.SelectSeries(FashionSetup_LT."Retail Price Reductions",
                                              PriceManagement_PT."No. Series",
                                              "No. Series")
        then begin
            NoSeriesManagement_LC.SetSeries("No.");
            exit(true);
        end;
    end;

    procedure TestModStatus()
    var
        DocumentFinishedErr: Label 'This document is finished. Changes are not allowed.';
    begin
        if not (Status = Status::Open) then
            Error(DocumentFinishedErr);
    end;

    local procedure RecalculateLines(PriceManagement_P: Record "BET FN Price Mgt Header"; xRoundedPriceCode_P: Code[10]; RoundedPriceCode_P: Code[10])
    var
        Item_LT: Record Item;
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
    begin
        // beterna TK 24.05.2020 #1326 B1060 Eckpreiscode wird nicht unterstützt
        if xRoundedPriceCode_P <> RoundedPriceCode_P then begin
            PriceManagement_P.TestModStatus();
            PriceManagementLine_LT.Reset();
            PriceManagementLine_LT.SetRange("Document No.", PriceManagement_P."No.");
            if PriceManagementLine_LT.FindSet(true, false) then
                repeat
                    if PriceManagementLine_LT."Perform Reduction" then begin
                        Item_LT.Get(PriceManagementLine_LT."Item No.");
                        if PriceManagementLine_LT."Colour Code" <> '' then
                            Item_LT.SetRange("BET FN Colour Filter", PriceManagementLine_LT."Colour Code");
                        PriceManagementMgt_LC.DeleteDetailLines(PriceManagementLine_LT);
                        PriceManagementMgt_LC.InsertDetailLines(PriceManagementLine_LT, Item_LT);
                    end;
                    PriceManagementLine_LT.Modify();
                until PriceManagementLine_LT.Next() = 0;
        end;
        // ...beterna TK 14.09.2017 #1003
    end;
}

