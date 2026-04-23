/// <summary>
/// [restacking]
/// </summary>
table 5594111 "BET FN Restacking Header"
{
    Caption = 'Restacking Header';
    DrillDownPageId = "BET FN Restacking List";
    LookupPageId = "BET FN Restacking List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Restacking Col. To-Loc." = rd,
                      tabledata "BET FN Restacking From-Loc." = rd,
                      tabledata "BET FN Restacking Header" = r,
                      tabledata "BET FN Restacking Inbound" = rd,
                      tabledata "BET FN Restacking Item Colour" = rd,
                      tabledata "BET FN Restacking Outbound" = rd,
                      tabledata "BET FN Restacking Scan Request" = rmd,
                      tabledata "BET FN Restacking To-Loc." = rd,
                      tabledata "User Setup" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No..';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup_LT."Restacking Nos.");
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
        field(8; "Item Colour Filtertext"; Text[250])
        {
            Caption = 'Item Colour Filtertext';
            ToolTip = 'Specifies the Item Colour Filtertext.';
        }
        field(9; "From-Location Filtertext"; Text[250])
        {
            Caption = 'From-Location Filtertext';
            ToolTip = 'Specifies the From-Location Filtertext.';
        }
        field(10; "No. of From Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking From-Loc." where("Document No." = field("No.")));
            Caption = 'No. of From Locations';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of From Locations.';
        }
        field(11; "No. of Item Colours"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Item Colour" where("Document No." = field("No.")));
            Caption = 'No. of Item Colours';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of Item Colours.';
        }
        field(12; "From-Locationgroup Filter"; Code[10])
        {
            Caption = 'From-Locationgroup Filter';
            ToolTip = 'Specifies the From-Locationgroup Filter.';
        }
        field(13; "No Item and Quantity Check"; Boolean)
        {
            Caption = 'No Item and Quantity Check';
            ToolTip = 'Specifies the value of the No Item and Quantity Check field.';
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
            OptionCaption = 'Open,Prepared,Outbound Qty. calc.,Inbound Qty. calc.,Released,Finished';
            OptionMembers = Open,Prepared,"Outbound Qty. calc.","Inbound Qty. calc.",Released,Finished;
            ToolTip = 'Specifies the Status.';
            trigger OnValidate()
            var
                RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
            begin
                case Status of
                    Status::"Outbound Qty. calc.":
                        begin
                            "Update outbound Qty. Date" := WorkDate();
                            "Update outbound Qty. Time" := Time();
                            "Update outbound by user" := BETFNHelpersGeneral.ReturnUserId();
                        end;
                    Status::"Inbound Qty. calc.":
                        begin
                            "Update inbound Qty. Date" := WorkDate();
                            "Update inbound Qty. Time" := Time();
                            "Update inbound by user" := BETFNHelpersGeneral.ReturnUserId();
                        end;
                    Status::Released:
                        begin
                            "Released Date" := WorkDate();
                            "Released Time" := Time();
                            "Released by user" := BETFNHelpersGeneral.ReturnUserId();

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
                            "Finished by user" := BETFNHelpersGeneral.ReturnUserId();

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
            TableRelation = "No. Series";
        }
        field(16; "Update outbound Qty. Date"; Date)
        {
            Caption = 'Update outbound Qty. Date';
            ToolTip = 'Specifies the Update outbound Qty. Date.';
        }
        field(17; "Update outbound Qty. Time"; Time)
        {
            Caption = 'Update outbound Qty. Time';
            ToolTip = 'Specifies the Update outbound Qty. Time.';
        }
        field(18; "Central Warehouse"; Code[10])
        {
            Caption = 'Central Warehouse';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Central Warehouse.';
        }
        field(19; "Starting Date Sales Rate"; Date)
        {
            Caption = 'Starting Date Sales Rate';
            ToolTip = 'Specifies the Starting Date Sales Rate.';
            trigger OnValidate()
            begin
                CheckStartEndDate();
            end;
        }
        field(20; "Ending Date Sales Rate"; Date)
        {
            Caption = 'Ending Date Sales Rate';
            ToolTip = 'Specifies the Ending Date Sales Rate.';
            trigger OnValidate()
            begin
                CheckStartEndDate();
            end;
        }
        field(21; "Update inbound Qty. Date"; Date)
        {
            Caption = 'Update inbound Qty. Date';
            Editable = false;
            ToolTip = 'Specifies the Update inbound Qty. Date.';
        }
        field(22; "Update inbound Qty. Time"; Time)
        {
            Caption = 'Update inbound Qty. Time';
            Editable = false;
            ToolTip = 'Specifies the Update inbound Qty. Time.';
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
            ToolTip = 'Specifies the No. of Loc. Scan not started.';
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
            ToolTip = 'Specifies the No. of Loc. Scan startNot fin.';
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
            ToolTip = 'Specifies the No. of Loc. Scan finished.';
        }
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
#pragma warning disable AS0086
        field(200; "Purchaser Code"; Code[20])
#pragma warning restore AS0086
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Purchaser Code.';
        }
        field(300; "Keep in Stock Qty. Date"; Date)
        {
            Caption = 'Keep in Stock Qty. Date';
            ToolTip = 'Specifies the Keep in Stock Qty. Date.';
        }
        field(301; "To-Location Filtertext"; Text[250])
        {
            Caption = 'To-Location Filtertext';
            ToolTip = 'Specifies the To-Location Filtertext.';
        }
        field(302; "No. of To-Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking To-Loc." where("Document No." = field("No.")));
            Caption = 'No. of To-Locations';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of To-Locations.';
        }
        field(303; "To-Locationgroup Filter"; Code[10])
        {
            Caption = 'To-Locationgroup Filter';
            ToolTip = 'Specifies the To-Locationgroup Filter.';
        }
        field(304; "Receipt before Date"; Date)
        {
            Caption = 'Receipt before Date';
            ToolTip = 'Specifies the Receipt before Date.';
        }
        field(305; "Minimum Sales Rate lower then"; Decimal)
        {
            BlankZero = true;
            Caption = 'Minimum Sales Rate lower then';
            DecimalPlaces = 0 : 2;
            MaxValue = 1;
            MinValue = 0;
            ToolTip = 'Specifies the Minimum Sales Rate lower then.';
        }
        field(306; "Item Colour Inv. lower then"; Decimal)
        {
            Caption = 'Item Colour Inv. lower then';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Item Colour Inv. lower then.';
        }
        field(307; "Item Colour Inv. greater then"; Decimal)
        {
            Caption = 'Item Colour Inv. greater then';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Item Colour Inv. greater then.';
        }
        field(308; "Mini. Sales Rate greater then"; Decimal)
        {
            BlankZero = true;
            Caption = 'Mini. Sales Rate greater then';
            DecimalPlaces = 0 : 2;
            MaxValue = 1;
            MinValue = 0;
            ToolTip = 'Specifies the Mini. Sales Rate greater then.';
        }
        field(400; "Update inbound by user"; Code[50])
        {
            Caption = 'Update inbound by user';
            Editable = false;
            ToolTip = 'Specifies the Update inbound by user.';
        }
        field(401; "Update outbound by user"; Code[50])
        {
            Caption = 'Update outbound by user';
            Editable = false;
            ToolTip = 'Specifies the Update outbound by user.';
        }
        field(402; "Released Date"; Date)
        {
            Caption = 'Released Date';
            Editable = false;
            ToolTip = 'Specifies the Released Date.';
        }
        field(403; "Released Time"; Time)
        {
            Caption = 'Released Time';
            Editable = false;
            ToolTip = 'Specifies the Released Time.';
        }
        field(404; "Released by user"; Code[50])
        {
            Caption = 'Released by user';
            Editable = false;
            ToolTip = 'Specifies the Released by user.';
        }
        field(405; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
            Editable = false;
            ToolTip = 'Specifies the Finished Date.';
        }
        field(406; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
            Editable = false;
            ToolTip = 'Specifies the Finished Time.';
        }
        field(407; "Finished by user"; Code[50])
        {
            Caption = 'Finished by user';
            Editable = false;
            ToolTip = 'Specifies the Finished by user.';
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
            ToolTip = 'Specifies the No. of Loc. Req. Printed.';
        }
        field(6; "Allow partly posting"; Boolean)
        {
            Caption = 'Allow partly posting';
            ToolTip = 'Specifies if the scan is allowed to post the document multiple times.';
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
        BETFNRestackingColToLoc: Record "BET FN Restacking Col. To-Loc.";
        RestackingFromLocation_LT: Record "BET FN Restacking From-Loc.";
        RestackingTransferQuantity_LT: Record "BET FN Restacking Inbound";
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
        RestackColourFromLocation_LT: Record "BET FN Restacking Outbound";
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        RestackingToLocation_LT: Record "BET FN Restacking To-Loc.";
        RestackingMgt: Codeunit "BET FN Restacking Mgt.";
    begin
        RestackingMgt.RestackingVerifyDelete(Rec);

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
        FashionSetup_LT: Record "BET FN Fashion Setup";
        UserSetup_LT: Record "User Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Restacking Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Restacking Nos."));
            if NoSeries.AreRelated(FashionSetup_LT."Restacking Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT."Restacking Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        if "Central Warehouse" = '' then
            "Central Warehouse" := FashionSetup_LT."Central Warehouse Retail";
        if "Keep in Stock Qty. Date" = 0D then
            "Keep in Stock Qty. Date" := WorkDate();
        if "Starting Date Sales Rate" = 0D then
            "Starting Date Sales Rate" := CalcDate('<-1M>', WorkDate());
        if "Ending Date Sales Rate" = 0D then
            "Ending Date Sales Rate" := WorkDate();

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
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        DatesInWrongOrderErr: Label '%1 must be after %2.', Comment = '%1 = Rec.FieldCaption("Starting Date Sales Rate"); %2 = Rec.FieldCaption("Ending Date Sales Rate")';

    procedure AssistEdit(RestackingHeader_PT: Record "BET FN Restacking Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RestackingHeader_LT: Record "BET FN Restacking Header";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        RestackingHeader_LT := Rec;
        if FashionSetup_LT."Restacking Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Restacking Nos."));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT."Restacking Nos.", RestackingHeader_PT."No. Series", RestackingHeader_LT."No. Series")
        then begin
            Rec := RestackingHeader_LT;
            Rec."No." := NoSeries.GetNextNo(RestackingHeader_LT."No. Series");
            exit(true);
        end;

    end;

    procedure CheckIfLinesExists(RestackingHeader_PT: Record "BET FN Restacking Header"; ThrowError_P: Boolean): Boolean
    var
        RestackingLocation_LT: Record "BET FN Restacking From-Loc.";
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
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

        if (not RestackingItemColour_LT.IsEmpty()) or
              (not RestackingLocation_LT.IsEmpty()) or
              (not RestackingSKUperLocation_LT.IsEmpty()) or
              (not RestackingSKUperLocation_LT.IsEmpty()) then begin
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

