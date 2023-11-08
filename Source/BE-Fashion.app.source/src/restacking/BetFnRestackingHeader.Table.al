/// <summary>
/// [restacking]
/// </summary>
table 5594111 "BET FN Restacking Header"
{
    Caption = 'Restacking Header';
    DrillDownPageId = "BET FN Restacking List";
    LookupPageId = "BET FN Restacking List";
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
                    NoSeriesMgt_LC.TestManual(FashionSetup_LT."Restacking Nos.");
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
        field(8; "Item Colour Filtertext"; Text[250])
        {
            Caption = 'Item Colour Filtertext';
            DataClassification = CustomerContent;
        }
        field(9; "From-Location Filtertext"; Text[250])
        {
            Caption = 'From-Location Filtertext';
            DataClassification = CustomerContent;
        }
        field(10; "No. of From Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking From-Loc." where("Document No." = field("No.")));
            Caption = 'No. of From Locations';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "No. of Item Colours"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Item Colour" where("Document No." = field("No.")));
            Caption = 'No. of Item Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "From-Locationgroup Filter"; Code[10])
        {
            Caption = 'From-Locationgroup Filter';
            DataClassification = CustomerContent;
        }
        field(13; "No Item and Quantity Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Item and Quantity Check';

            trigger OnValidate()
            var
                AlreadyReleasedErr: Label 'The Restacking Document is already released.';
            begin
                if Rec.Status >= Rec.Status::Released then
                    Error(AlreadyReleasedErr);
            end;
        }
        field(14; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionCaption = 'Open,Prepared,Outbound Qty. calc.,Inbound Qty. calc.,Released,Finished';
            OptionMembers = Open,Prepared,"Outbound Qty. calc.","Inbound Qty. calc.",Released,Finished;

            trigger OnValidate()
            var
                RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
            begin
                case Status of
                    Status::"Outbound Qty. calc.":
                        begin
                            "Update outbound Qty. Date" := WorkDate();
                            "Update outbound Qty. Time" := Time();
                            "Update outbound by user" := UserId();
                        end;
                    Status::"Inbound Qty. calc.":
                        begin
                            "Update inbound Qty. Date" := WorkDate();
                            "Update inbound Qty. Time" := Time();
                            "Update inbound by user" := UserId();
                        end;
                    Status::Released:
                        begin
                            "Released Date" := WorkDate();
                            "Released Time" := Time();
                            "Released by user" := UserId();

                            RestackingScanRequest_LT.Reset();
                            RestackingScanRequest_LT.SetRange("Document No.", "No.");
                            RestackingScanRequest_LT.SetRange("Automatic Doc. finished", true);
                            if not RestackingScanRequest_LT.IsEmpty() then
                                RestackingScanRequest_LT.ModifyAll("Document finished", false);
                            RestackingScanRequest_LT.SetRange("Automatic Doc. finished");
                            if not RestackingScanRequest_LT.IsEmpty() then
                                RestackingScanRequest_LT.ModifyAll("Automatic Doc. finished", false);
                        end;
                    Status::Finished:
                        begin
                            "Finished Date" := WorkDate();
                            "Finished Time" := Time();
                            "Finished by user" := UserId();

                            RestackingScanRequest_LT.Reset();
                            RestackingScanRequest_LT.SetRange("Document No.", "No.");
                            RestackingScanRequest_LT.SetRange("Document finished", false);
                            if not RestackingScanRequest_LT.IsEmpty() then
                                RestackingScanRequest_LT.ModifyAll("Automatic Doc. finished", true);
                            RestackingScanRequest_LT.SetRange("Document finished");
                            if not RestackingScanRequest_LT.IsEmpty() then
                                RestackingScanRequest_LT.ModifyAll("Document finished", true);
                        end;
                    else
                end;
            end;
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(16; "Update outbound Qty. Date"; Date)
        {
            Caption = 'Update outbound Qty. Date';
            DataClassification = CustomerContent;
        }
        field(17; "Update outbound Qty. Time"; Time)
        {
            Caption = 'Update outbound Qty. Time';
            DataClassification = CustomerContent;
        }
        field(18; "Central Warehouse"; Code[10])
        {
            Caption = 'Central Warehouse';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(19; "Starting Date Sales Rate"; Date)
        {
            Caption = 'Starting Date Sales Rate';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckStartEndDate();
            end;
        }
        field(20; "Ending Date Sales Rate"; Date)
        {
            Caption = 'Ending Date Sales Rate';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckStartEndDate();
            end;
        }
        field(21; "Update inbound Qty. Date"; Date)
        {
            Caption = 'Update inbound Qty. Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(22; "Update inbound Qty. Time"; Time)
        {
            Caption = 'Update inbound Qty. Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(23; "No. of Loc. Scan not started"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Scan Request" where("Document No." = field("No."),
                                                                        "Scan started" = const(false),
                                                                        "Scan finished" = const(false)));
            Caption = 'No. of Loc. Scan not started';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "No. of Loc. Scan startNot fin"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Scan Request" where("Document No." = field("No."),
                                                                        "Scan started" = const(true),
                                                                        "Scan finished" = const(false)));
            Caption = 'No. of Loc. Scan startNot fin';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "No. of Loc. Scan finished"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Scan Request" where("Document No." = field("No."),
                                                                        "Scan started" = const(true),
                                                                        "Scan finished" = const(true)));
            Caption = 'No. of Loc. Scan finished';
            Editable = false;
            FieldClass = FlowField;
        }
        // beterna CLI 10.11.21 Feld nach Absprache mit FDE auskommentiert...
        // field(102; Comment; Boolean)
        // {
        //     CalcFormula = exist ("Comment Line" where("Table Name" = const("18"),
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
        field(200; "Purchaser Code"; Code[10])
        {
            Caption = 'Purchaser Code';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser";
        }
        field(300; "Keep in Stock Qty. Date"; Date)
        {
            Caption = 'Keep in Stock Qty. Date';
            DataClassification = CustomerContent;
        }
        field(301; "To-Location Filtertext"; Text[250])
        {
            Caption = 'To-Location Filtertext';
            DataClassification = CustomerContent;
        }
        field(302; "No. of To-Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking To-Loc." where("Document No." = field("No.")));
            Caption = 'No. of To-Locations';
            Editable = false;
            FieldClass = FlowField;
        }
        field(303; "To-Locationgroup Filter"; Code[10])
        {
            Caption = 'To-Locationgroup Filter';
            DataClassification = CustomerContent;
        }
        field(304; "Receipt before Date"; Date)
        {
            Caption = 'Receipt before Date';
            DataClassification = CustomerContent;
        }
        field(305; "Minimum Sales Rate lower then"; Decimal)
        {
            BlankZero = true;
            Caption = 'Minimum Sales Rate lower then';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MaxValue = 1;
            MinValue = 0;
        }
        field(306; "Item Colour Inv. lower then"; Decimal)
        {
            Caption = 'Item Colour Inv. lower then';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(307; "Item Colour Inv. greater then"; Decimal)
        {
            Caption = 'Item Colour Inv. greater then';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(308; "Mini. Sales Rate greater then"; Decimal)
        {
            BlankZero = true;
            Caption = 'Mini. Sales Rate greater then';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MaxValue = 1;
            MinValue = 0;
        }
        field(400; "Update inbound by user"; Code[50])
        {
            Caption = 'Update inbound by user';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(401; "Update outbound by user"; Code[50])
        {
            Caption = 'Update outbound by user';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(402; "Released Date"; Date)
        {
            Caption = 'Released Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(403; "Released Time"; Time)
        {
            Caption = 'Released Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(404; "Released by user"; Code[50])
        {
            Caption = 'Released by user';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(405; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(406; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(407; "Finished by user"; Code[50])
        {
            Caption = 'Finished by user';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(500; "No. of Loc. To Scan"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Scan Request" where("Document No." = field("No.")));
            Caption = 'No. of Loc. to Scan';
            Editable = false;
            FieldClass = FlowField;
        }
        field(501; "No. of Loc. Req. Printed"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Scan Request" where("Document No." = field("No."),
                                                                        "Requestlist Printed" = const(true)));
            Caption = 'No. of Loc. Req. Printed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Allow partly posting"; Boolean)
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
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
        RestackingFromLocation_LT: Record "BET FN Restacking From-Loc.";
        RestackingToLocation_LT: Record "BET FN Restacking To-Loc.";
        RestackColourFromLocation_LT: Record "BET FN Restacking Outbound";
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        RestackingTransferQuantity_LT: Record "BET FN Restacking Inbound";
        BETFNRestackingColToLoc: Record "BET FN Restacking Col. To-Loc.";
    begin
        RestackingItemColour_LT.Reset();
        RestackingItemColour_LT.SetRange("Document No.", "No.");
        RestackingItemColour_LT.DeleteAll();

        RestackingFromLocation_LT.Reset();
        RestackingFromLocation_LT.SetRange("Document No.", "No.");
        RestackingFromLocation_LT.DeleteAll();

        RestackingToLocation_LT.Reset();
        RestackingToLocation_LT.SetRange("Document No.", "No.");
        RestackingToLocation_LT.DeleteAll();

        RestackColourFromLocation_LT.Reset();
        RestackColourFromLocation_LT.SetRange("Document No.", "No.");
        RestackColourFromLocation_LT.DeleteAll();

        RestackingTransferQuantity_LT.Reset();
        RestackingTransferQuantity_LT.SetRange("Document No.", "No.");
        RestackingTransferQuantity_LT.DeleteAll();

        RestackingScanRequest_LT.Reset();
        RestackingScanRequest_LT.SetRange("Document No.", "No.");
        RestackingScanRequest_LT.DeleteAll();

        BETFNRestackingColToLoc.Reset();
        BETFNRestackingColToLoc.SetRange("Document No.", "No.");
        BETFNRestackingColToLoc.DeleteAll();
    end;

    trigger OnInsert()
    var
        UserSetup_LT: Record "User Setup";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            FashionSetup_LT.TestField("Restacking Nos.");
            NoSeriesMgt_LC.InitSeries(FashionSetup_LT."Restacking Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;

        if "Central Warehouse" = '' then
            "Central Warehouse" := FashionSetup_LT."Central Warehouse Retail";
        if "Keep in Stock Qty. Date" = 0D then
            "Keep in Stock Qty. Date" := WorkDate();
        if "Starting Date Sales Rate" = 0D then
            "Starting Date Sales Rate" := CalcDate('<-1M>', WorkDate());
        if "Ending Date Sales Rate" = 0D then
            "Ending Date Sales Rate" := WorkDate();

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

    var
        DatesInWrongOrderErr: Label '%1 must be after %2.', Comment = '%1 = Rec.FieldCaption("Starting Date Sales Rate"); %2 = Rec.FieldCaption("Ending Date Sales Rate")';

    procedure AssistEdit(RestackingHeader_PT: Record "BET FN Restacking Header"): Boolean
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        RestackingHeader_LT := Rec;
        FashionSetup_LT.TestField("Restacking Nos.");
        if NoSeriesMgt_LC.SelectSeries(FashionSetup_LT."Restacking Nos.", RestackingHeader_PT."No. Series", RestackingHeader_LT."No. Series")
        then begin
            NoSeriesMgt_LC.SetSeries(RestackingHeader_LT."No.");
            Rec := RestackingHeader_LT;
            exit(true);
        end;

    end;

    procedure CheckIfLinesExists(RestackingHeader_PT: Record "BET FN Restacking Header"; ThrowError_P: Boolean): Boolean
    var
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
        RestackingLocation_LT: Record "BET FN Restacking From-Loc.";
        RestackingSKUperLocation_LT: Record "BET FN Restacking Outbound";
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        LinesExist_Err: Label 'Action not allowed, lines exists!';
    begin
        RestackingItemColour_LT.Reset();
        RestackingItemColour_LT.SetRange("Document No.", RestackingHeader_PT."No.");

        RestackingLocation_LT.Reset();
        RestackingLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");

        RestackingSKUperLocation_LT.Reset();
        RestackingSKUperLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");

        RestackingScanRequest_LT.Reset();
        RestackingScanRequest_LT.SetRange("Document No.", RestackingHeader_PT."No.");

        if (not RestackingItemColour_LT.IsEmpty) or
              (not RestackingLocation_LT.IsEmpty) or
              (not RestackingSKUperLocation_LT.IsEmpty) or
              (not RestackingSKUperLocation_LT.IsEmpty) then begin
            if ThrowError_P then
                Error(LinesExist_Err);
            exit(true);
        end;
        exit(false);
    end;

    local procedure CheckStartEndDate()
    begin
        if ("Ending Date Sales Rate" <> 0D) and
              ("Starting Date Sales Rate" > "Ending Date Sales Rate")
        then
            Error(DatesInWrongOrderErr,
                FieldCaption("Starting Date Sales Rate"),
                FieldCaption("Ending Date Sales Rate"));
    end;
}

