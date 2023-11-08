/// <summary>
/// [pullback]
/// </summary>
table 5594100 "BET FN Pull Back Header"
{
    Caption = 'Pull Back Header';
    DrillDownPageId = "BET FN Pull Back List";
    LookupPageId = "BET FN Pull Back List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeriesMgt_LC: Codeunit NoSeriesManagement;
            begin
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeriesMgt_LC.TestManual(FashionSetup_LT."Pull Back Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(3; "Created Time"; Time)
        {
            Caption = 'Created Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5; Description; Text[30])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(6; "Pull Back to Location"; Code[10])
        {
            Caption = 'Pull Back to Location';
            DataClassification = CustomerContent;
            TableRelation = Location;

            trigger OnValidate()
            begin
                TestStatus();

                CheckIfLinesExists(Rec, true);
                CheckPullBackLocation(Rec);
            end;
        }
        field(7; "Pull Back to all. Block. Loc."; Boolean)
        {
            Caption = 'Pull Back to all. Block. Loc.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
                CheckPullBackLocation(Rec);
            end;
        }
        field(8; "Item Colour Filtertext"; Text[250])
        {
            Caption = 'Item Colour Filtertext';
            DataClassification = CustomerContent;
        }
        field(9; "Location Filtertext"; Text[250])
        {
            Caption = 'Location Filtertext';
            DataClassification = CustomerContent;
        }
        field(10; "No. of From Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back From Location" where("Document No." = field("No.")));
            Caption = 'No. of From Locations';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "No. of Item Colours"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back Item Colour" where("Document No." = field("No.")));
            Caption = 'No. of Item Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Locationgroup Filter"; Code[10])
        {
            Caption = 'Locationgroup Filter';
            DataClassification = CustomerContent;
        }
        field(13; "Scan allow only this Items"; Boolean)
        {
            Caption = 'Scan allow only this Items';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(14; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionCaption = 'Open,Prepared,SKU per Location calculated,Scan,Finished';
            OptionMembers = Open,Prepared,"SKU per Location calculated",Scan,Finished;

            trigger OnValidate()
            var
                PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
            begin
                if Status = Status::Finished then begin
                    PullBackScanRequest_LT.Reset();
                    PullBackScanRequest_LT.SetRange("Document No.", "No.");
                    PullBackScanRequest_LT.ModifyAll("Document Finished", true);
                end;
            end;
        }
        field(15; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(16; "Update SKU per Location Date"; Date)
        {
            Caption = 'Update SKU per Location Date';
            DataClassification = CustomerContent;
        }
        field(17; "Update SKU per Location Time"; Time)
        {
            Caption = 'Update SKU per Location Time';
            DataClassification = CustomerContent;
        }
        field(18; "No. of Loc. Scan not started"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back Scan Request" where("Document No." = field("No."),
                                                                        "Scan Started" = const(false),
                                                                        "Scan Finished" = const(false)));
            Caption = 'No. of Loc. Scan not started';
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; "No. of Loc. Scan startNot fin"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back Scan Request" where("Document No." = field("No."),
                                                                        "Scan Started" = const(true),
                                                                        "Scan Finished" = const(false)));
            Caption = 'No. of Loc. Scan started and not finished';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "No. of Loc. Scan finished"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back Scan Request" where("Document No." = field("No."),
                                                                        "Scan Started" = const(true),
                                                                        "Scan Finished" = const(true)));
            Caption = 'No. of Loc. Scan finished';
            Editable = false;
            FieldClass = FlowField;
        }
        // beterna CLI 10.11.21 Feld nach Absprache mit FDE auskommentiert...
        // field(21; Comment; Boolean)
        // {
        //     CalcFormula = exist ("Comment Line" where("Table Name" = const("17"),
        //                                               "No." = field("No.")));
        //     CaptionML = DEU = 'Bemerkung',
        //                 ENU = 'Comment',
        //                 ESP = 'Comentario',
        //                 FRA = 'Commentaires',
        //                 HUN = 'Megjegyzés',
        //                 ITA = 'Commento',
        //                 NLD = 'Opmerking',
        //                 ITS = 'Commento',
        //                 FRS = 'Commentaires';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        // ...beterna CLI 10.11.21
        field(22; "All Sizes"; Boolean)
        {
            Caption = 'All Sizes send back';
            DataClassification = CustomerContent;

            ObsoleteReason = '#26273 Pending removal - field will be removed in future updates. Use Ignore on SKU per Loc instead.';
            ObsoleteTag = '22.1';
            ObsoleteState = Pending;

            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(23; Startdate; Date)
        {
            Caption = 'Start date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(24; Enddate; Date)
        {
            Caption = 'End date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(25; "Return Reason Code"; Code[10])
        {
            Caption = 'Return Reason Code';
            DataClassification = CustomerContent;
            TableRelation = "Return Reason";

            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(26; "Return Reason Description"; Text[100])
        {
            CalcFormula = lookup("Return Reason".Description where(Code = field("Return Reason Code")));
            Caption = 'Return Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Pull Back to Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Pull Back to Location")));
            Caption = 'Pull Back to Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Document Type"; enum "BET FN Pull Back Doc Types")
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
            InitValue = "Pull back-to Vendor";

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
                if "Document Type" <> xRec."Document Type" then
                    case "Document Type" of
                        "Document Type"::"Pull back-to Vendor":
                            begin
                                Validate("Pull Back to Location", '');
                                "Scan allow only this Items" := true;
                            end;
                        "Document Type"::"Pull back-to Location":
                            Validate("Pullback to Vendor No.", '');
                        else
                            "Scan allow only this Items" := false;
                    end;
            end;
        }
        field(110; "Pullback to Vendor No."; Code[20])
        {
            Caption = 'Pullback to Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
            ValidateTableRelation = true;

            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                CheckIfLinesExists(Rec, true);
                if "Document Type" = "Document Type"::"Pull back-to Vendor" then begin
                    if not Vendor.Get("Pullback to Vendor No.") then
                        Clear(Vendor);
                end else
                    "Pullback to Vendor No." := '';
            end;
        }
        field(111; "Pullback to Vendor Name"; Text[100])
        {
            Caption = 'Pullback to Vendor Name';
            CalcFormula = lookup(Vendor.Name where("No." = field("Pullback to Vendor No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Purchaser Code"; Code[10])
        {
            Caption = 'Purchaser Code';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser";
        }
        field(201; "Total Inventory"; Decimal)
        {
            CalcFormula = sum("BET FN Pull Back SKU per Loc."."Inventory Quantity" where("Document No." = field("No.")));
            Caption = 'Total Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Allow partly posting"; Boolean)
        {
            Caption = 'Allow partly posting';
            DataClassification = CustomerContent;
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
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        PullBackLocations_LT: Record "BET FN Pull Back From Location";
        PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
    begin
        PullBackItemColour_LT.Reset();
        PullBackItemColour_LT.SetRange("Document No.", "No.");
        PullBackItemColour_LT.DeleteAll(true);

        PullBackLocations_LT.Reset();
        PullBackLocations_LT.SetRange("Document No.", "No.");
        PullBackLocations_LT.DeleteAll(true);

        PullBackSKUPerLocation_LT.Reset();
        PullBackSKUPerLocation_LT.SetRange("Document No.", "No.");
        PullBackSKUPerLocation_LT.DeleteAll(true);

        PullBackScanRequest_LT.Reset();
        PullBackScanRequest_LT.SetRange("Document No.", "No.");
        PullBackScanRequest_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        UserSetup_LT: Record "User Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            FashionSetup_LT.TestField("Pull Back Nos.");
            NoSeriesMgt_LC.InitSeries(FashionSetup_LT."Pull Back Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;

        "Created Date" := WorkDate();
        "Created Time" := Time();
        "Created by user" := UserId();

        if not UserSetup_LT.Get(UserId()) then
            Clear(UserSetup_LT);

        if UserSetup_LT."Salespers./Purch. Code" <> '' then
            Validate("Purchaser Code", UserSetup_LT."Salespers./Purch. Code");
    end;

    trigger OnModify()
    begin
        CheckIfLinesExists(Rec, false);
    end;

    procedure AssistEdit(OldPullBackHeader_PT: Record "BET FN Pull Back Header"): Boolean
    var
        PullBackHeader_LT: Record "BET FN Pull Back Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        PullBackHeader_LT := Rec;
        FashionSetup_LT.TestField("Pull Back Nos.");
        if NoSeriesMgt_LC.SelectSeries(FashionSetup_LT."Pull Back Nos.", OldPullBackHeader_PT."No. Series", PullBackHeader_LT."No. Series")
        then begin
            NoSeriesMgt_LC.SetSeries(PullBackHeader_LT."No.");
            Rec := PullBackHeader_LT;
            exit(true);
        end;

    end;

    procedure CheckPullBackLocation(PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        Identical_Err: Label '%1 and %2 are both active!', Comment = '%1 = PullBackHeader_PT.FieldCaption("Pull Back to Location"), %2 = PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc.")';
    begin
        if (PullBackHeader_PT."Pull Back to Location" <> '') and PullBackHeader_PT."Pull Back to all. Block. Loc." then
            Error(Identical_Err, PullBackHeader_PT.FieldCaption("Pull Back to Location"),
                                            PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc."));
    end;

    procedure CheckIfLinesExists(PullBackHeader_PT: Record "BET FN Pull Back Header"; ThrowError_P: Boolean): Boolean
    var
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        PullBackLocations_LT: Record "BET FN Pull Back From Location";
        PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
        ActionNotAllowed_Err: Label 'Action not allowed, lines exists!';
    begin
        PullBackItemColour_LT.Reset();
        PullBackItemColour_LT.SetRange("Document No.", PullBackHeader_PT."No.");

        PullBackLocations_LT.Reset();
        PullBackLocations_LT.SetRange("Document No.", PullBackHeader_PT."No.");

        PullBackSKUPerLocation_LT.Reset();
        PullBackSKUPerLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");

        PullBackScanRequest_LT.Reset();
        PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");

        if (not PullBackItemColour_LT.IsEmpty) or
              (not PullBackLocations_LT.IsEmpty) or
              (not PullBackSKUPerLocation_LT.IsEmpty) or
              (not PullBackScanRequest_LT.IsEmpty)
        then begin
            if ThrowError_P then
                Error(ActionNotAllowed_Err);
            exit(true);
        end;
        exit(false);
    end;

    procedure TestStatus()
    var
        ChangeNotAllowed_Err: Label 'Change in that status of the document not allowed.';
    begin
        if Status > Status::Prepared then
            Error(ChangeNotAllowed_Err);
    end;
}

