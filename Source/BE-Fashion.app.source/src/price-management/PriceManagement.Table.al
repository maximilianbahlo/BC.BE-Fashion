table 5079251 "Price Management"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 + 12.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV SF 26.03.15 Löschen Preisverwaltung Lagerorte
    // beterna TK 14.09.2017 #1003 Preisverwaltung beachtet Preisgruppen nicht
    // beterna FD 05.09.18  - Kopplung In-Season <> Preisverwaltung
    // beterna CLI 25.10.2018 - #1005: Textkonstante 5079205_G angepasst, Funktion ReductionDate-OnValidate angepasst
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 4 No. Series

    Caption = 'Price Management';
    DrillDownPageID = "Price Management List";
    LookupPageID = "Price Management List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgmt_GC.TestManual(FashionSetup_GT."Retail Price Reductions");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "Price Management Line";
                PriceMgtDetailLine_LT: Record "Price Management Detail Line";
                AllAttributesProtectedErr: Label 'The state of reduction is %1 -  all attributes are protected.', Comment = '%1';
            begin
                if "Reduction Date" <> xRec."Reduction Date" then begin

                    if (Status <> Status::Open) and (Status <> Status::Processed) then
                        Error(StrSubstNo(AllAttributesProtectedErr, Status::Released));  // beterna CLI 25.10.2018

                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", "No.");
                    if PriceManagementLine_LT.FindSet(true, false) then
                        PriceManagementLine_LT.ModifyAll("Reduction Date", "Reduction Date");

                    PriceMgtDetailLine_LT.Reset();
                    PriceMgtDetailLine_LT.SetRange("Document No.", "No.");
                    if PriceMgtDetailLine_LT.FindSet(true, false) then
                        PriceMgtDetailLine_LT.ModifyAll("Reduction Date", "Reduction Date");
                end;
            end;
        }
        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(10; "Expected Reduction Amount"; Decimal)
        {
            CalcFormula = Sum ("Price Management Detail Line"."Exp. Reduction Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Expected Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Reduction Amount"; Decimal)
        {
            CalcFormula = Sum ("Price Management Detail Line"."Reduction Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Expected Inventory Sales Value"; Decimal)
        {
            CalcFormula = Sum ("Price Management Detail Line"."Exp. Inventory Sales Value" WHERE("Document No." = FIELD("No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Inventory Sales Value"; Decimal)
        {
            CalcFormula = Sum ("Price Management Detail Line"."Inventory Sales Value" WHERE("Document No." = FIELD("No.")));
            Caption = 'Gross Sales Amount before Reduction';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Processed,Released';
            OptionMembers = Open,Processed,Released;
        }
        field(15; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
        }
        field(16; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(17; "Default Reduction %"; Decimal)
        {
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
            Caption = 'Use Rounded Prices';

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "Price Management Line";
            begin
                TestModStatus();

                PriceManagementLine_LT.Reset();
                PriceManagementLine_LT.SetRange("Document No.", "No.");
                PriceManagementLine_LT.SetRange("Perform Reduction", true);
                if PriceManagementLine_LT.FindSet(true, false) then
                    repeat
                        PriceManagementLine_LT.Validate("Use Rounded Prices Table", "Use Rounded Prices");
                        PriceManagementLine_LT.Modify();
                    until PriceManagementLine_LT.Next() = 0;
            end;
        }
        field(19; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            Description = 'beterna TK 14.09.2017 Default Customer Price Group -> Customer Price Group';
            TableRelation = "Customer Price Group";

            trigger OnValidate()
            var
                PriceManagementLine_LT: Record "Price Management Line";
                Item_LT: Record Item;
                PriceManagementMgt_LC: Codeunit "Price Management Mgt.";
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
                                    Item_LT.SetRange("Colour Filter", PriceManagementLine_LT."Colour Code");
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
            DataClassification = ToBeClassified;
            Description = 'beterna FD 05.09.18 Kopplung In-Season <> Preisverwaltung';
        }
        field(5407700; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407701; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407702; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407703; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407704; "Source Entry No."; Integer)
        {
            Caption = 'Source Entry No.';
            Description = 'BEDAV CZ 12.02.16';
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
    begin
        TestModStatus();

        PriceManagementLine_GT.Reset();
        PriceManagementLine_GT.SetRange("Document No.", "No.");
        PriceManagementLine_GT.DeleteAll(true);

        PriceManagementLocation_GT.Reset();
        PriceManagementLocation_GT.SetRange("Document No.", "No.");
        PriceManagementLocation_GT.DeleteAll(true);
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Retail Price Reductions");
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT."Retail Price Reductions", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Reduction Date" := WorkDate() + 1;
        "Created by User" := UserId();
        "Creation Date" := WorkDate();

        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Retail Price Group");
        "Customer Price Group" := FashionSetup_GT."Retail Price Group";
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
        FashionSetup_GT: Record "Fashion Setup";
        PriceManagementLine_GT: Record "Price Management Line";
        PriceManagementLocation_GT: Record "Price Management Location";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;
        
    [Scope('OnPrem')]
    procedure AssistEdit(PriceManagement_PT: Record "Price Management"): Boolean
    var
        FashionSetup_LT: Record "Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Retail Price Reductions");
        if NoSeriesManagement_LC.SelectSeries(FashionSetup_LT."Retail Price Reductions",
                                              PriceManagement_PT."No. Series",
                                              "No. Series")
        then begin
            FashionSetup_LT.Get();
            NoSeriesManagement_LC.SetSeries("No.");
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure TestModStatus()
    var
        DocumentFinishedErr: Label 'This document is finished. No more changes are allowed.';
    begin
        if not (Status = Status::Open) then
            Error(DocumentFinishedErr);
    end;
}

