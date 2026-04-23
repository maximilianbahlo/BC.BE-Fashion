/// <summary>
/// [pullback]
/// </summary>
table 5594100 "BET FN Pull Back Header"
{
    Caption = 'Pull Back Header';
    DrillDownPageId = "BET FN Pull Back List";
    LookupPageId = "BET FN Pull Back List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Pull Back From Location" = rd,
                      tabledata "BET FN Pull Back Header" = r,
                      tabledata "BET FN Pull Back Item Colour" = rd,
                      tabledata "BET FN Pull Back Scan Request" = rmd,
                      tabledata "BET FN Pull Back SKU per Loc." = rd,
                      tabledata "User Setup" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup_LT."Pull Back Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Created Date.';
        }
        field(3; "Created Time"; Time)
        {
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Created Time.';
        }
        field(4; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Created by user.';
        }
        field(5; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; "Pull Back to Location"; Code[10])
        {
            Caption = 'Pull Back to Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Pull Back to Location.';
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
            ToolTip = 'Specifies the Pull Back to all. Block. Loc..';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
                CheckPullBackLocation(Rec);
            end;
        }
        field(8; "Item Colour Filtertext"; Text[250])
        {
            Caption = 'Item Colour Filtertext';
            ToolTip = 'Specifies the Item Colour Filtertext.';
        }
        field(9; "Location Filtertext"; Text[250])
        {
            Caption = 'Location Filtertext';
            ToolTip = 'Specifies the Location Filtertext.';
        }
        field(10; "No. of From Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back From Location" where("Document No." = field("No.")));
            Caption = 'No. of From Locations';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of From Locations.';
        }
        field(11; "No. of Item Colours"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back Item Colour" where("Document No." = field("No.")));
            Caption = 'No. of Item Colours';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of Item Colours.';
        }
        field(12; "Locationgroup Filter"; Code[10])
        {
            Caption = 'Locationgroup Filter';
            ToolTip = 'Specifies the Locationgroup Filter.';
        }
        field(13; "Scan allow only this Items"; Boolean)
        {
            Caption = 'Scan allow only this Items';
            InitValue = true;
            ToolTip = 'Specifies the Scan allow only this Items.';
        }
        field(14; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Prepared,SKU per Location calculated,Scan,Finished';
            OptionMembers = Open,Prepared,"SKU per Location calculated",Scan,Finished;
            ToolTip = 'Specifies the Status.';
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
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(16; "Update SKU per Location Date"; Date)
        {
            Caption = 'Update SKU per Location Date';
            ToolTip = 'Specifies the Update SKU per Location Date.';
        }
        field(17; "Update SKU per Location Time"; Time)
        {
            Caption = 'Update SKU per Location Time';
            ToolTip = 'Specifies the Update SKU per Location Time.';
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
            ToolTip = 'Specifies the No. of Loc. Scan not started.';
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
            ToolTip = 'Specifies the No. of Loc. Scan started and not finished.';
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
            ToolTip = 'Specifies the No. of Loc. Scan finished.';
        }
        field(22; "All Sizes"; Boolean)
        {
            Caption = 'All Sizes send back';

            ObsoleteReason = '#26273 Removed - field will be removed in future updates. Use Ignore on SKU per Loc instead.';
            ObsoleteTag = '22.1';
            ObsoleteState = Removed;
            ToolTip = 'Specifies the All Sizes send back.';
        }
        field(23; Startdate; Date)
        {
            Caption = 'Start date';
            ToolTip = 'Specifies the Start date.';
            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(24; Enddate; Date)
        {
            Caption = 'End date';
            ToolTip = 'Specifies the End date.';
            trigger OnValidate()
            begin
                TestStatus();
            end;
        }
        field(25; "Return Reason Code"; Code[10])
        {
            Caption = 'Return Reason Code';
            TableRelation = "Return Reason";
            ToolTip = 'Specifies the Return Reason Code.';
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
            ToolTip = 'Specifies the Return Reason Description.';
        }
        field(27; "Pull Back to Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Pull Back to Location")));
            Caption = 'Pull Back to Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Pull Back to Location Name.';
        }
        field(100; "Document Type"; Enum "BET FN Pull Back Doc Types")
        {
            Caption = 'Document Type';
            InitValue = "Pull back-to Vendor";
            ToolTip = 'Specifies the Document Type.';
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
            TableRelation = Vendor;
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Vendor No.';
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
            ToolTip = 'Specifies the Vendor Name.';
        }
#pragma warning disable AS0086
        field(200; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Purchaser Code.';
        }
#pragma warning restore AS0086
        field(201; "Total Inventory"; Decimal)
        {
            CalcFormula = sum("BET FN Pull Back SKU per Loc."."Inventory Quantity" where("Document No." = field("No.")));
            Caption = 'Total Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Inventory.';
        }
        field(21; "Allow partly posting"; Boolean)
        {
            Caption = 'Allow partly posting';
            ToolTip = 'Specifies if the scan is allowed to post the document multiple times.';
        }
        field(28; "No. of Create Scan Document"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Pull Back Scan Request" where("Document No." = field("No.")));
            Caption = 'No. of Create Scan Document';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Count of created Scan Documents for this process. It is used for status calculation.';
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
        PullBackLocations_LT: Record "BET FN Pull Back From Location";
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
        PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Pull Back Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Pull Back Nos."));
            if NoSeries.AreRelated(FashionSetup_LT."Pull Back Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT."Pull Back Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        if not UserSetup_LT.Get(UserId()) then
            Clear(UserSetup_LT);

        if UserSetup_LT."Salespers./Purch. Code" <> '' then
            Validate("Purchaser Code", CopyStr(UserSetup_LT."Salespers./Purch. Code", 1, MaxStrLen("Purchaser Code")));
    end;

    trigger OnModify()
    begin
        CheckIfLinesExists(Rec, false);
    end;

    procedure AssistEdit(OldPullBackHeader_PT: Record "BET FN Pull Back Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PullBackHeader_LT: Record "BET FN Pull Back Header";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        PullBackHeader_LT := Rec;
        if FashionSetup_LT."Pull Back Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Pull Back Nos."));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT."Pull Back Nos.", OldPullBackHeader_PT."No. Series", PullBackHeader_LT."No. Series")
        then begin
            Rec := PullBackHeader_LT;
            Rec."No." := NoSeries.GetNextNo(PullBackHeader_LT."No. Series");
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
        PullBackLocations_LT: Record "BET FN Pull Back From Location";
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
        PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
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

        if (not PullBackItemColour_LT.IsEmpty()) or
              (not PullBackLocations_LT.IsEmpty()) or
              (not PullBackSKUPerLocation_LT.IsEmpty()) or
              (not PullBackScanRequest_LT.IsEmpty())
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

