/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581070 "BET FN Item Restg Header"
{
    Caption = 'Item Restacking Header';
    DrillDownPageID = "BET FN Item Restg List";
    LookupPageID = "BET FN Item Restg List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                BETFNFashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeriesManagement_LC: Codeunit NoSeriesManagement;
            begin
                BETFNFashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeriesManagement_LC.TestManual(BETFNFashionSetup_LT."Restacking Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Give Away Locations and Outbound Quantities calculated,Inbound Quantities calculated,Released for Scanning,Finished';
            OptionMembers = Open,"Give Away Locations and Outbound Quantities calculated","Inbound Quantities calculated","Released for Scanning",Finished;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                case Status of
                    Status::"Released for Scanning":
                        begin
                            "Released Date" := WorkDate();
                            "Released Time" := Time;
                            "Released by user" := UserId();
                        end;
                    Status::Finished:
                        begin
                            "Finished Date" := WorkDate();
                            "Finished Time" := Time;
                            "Finished by user" := UserId();
                        end;
                    else
                end;
            end;
        }
        field(10; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(11; "Created Time"; Time)
        {
            Caption = 'Created Time';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(12; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(13; "Released Date"; Date)
        {
            Caption = 'Released Date';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(14; "Released Time"; Time)
        {
            Caption = 'Released Time';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(15; "Released by user"; Code[50])
        {
            Caption = 'Released by user';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(16; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(17; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(18; "Finished by user"; Code[50])
        {
            Caption = 'Finished by user';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(30; "Starting Date Sales Rate"; Date)
        {
            Caption = 'Starting Date Sales Rate';
            DataClassification = CustomerContent;
        }
        field(31; "Ending Date Sales Rate"; Date)
        {
            Caption = 'Ending Date Sales Rate';
            DataClassification = CustomerContent;
        }
        field(32; "Item Colour Inv. lower then"; Decimal)
        {
            Caption = 'Inventory Item Colour lower then';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(33; "Item Colour Inv. greater then"; Decimal)
        {
            Caption = 'Inventory Item Colour greater then';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(34; "Sales Rate lower then"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate lower then';
            DecimalPlaces = 0 : 2;
            MaxValue = 1;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(35; "Sales Rate greater then"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate greater then';
            DecimalPlaces = 0 : 2;
            MaxValue = 1;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(36; "Receipt before Date"; Date)
        {
            Caption = 'Receipt before Date';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNItemRestgItemColour_LT: Record "BET FN Item Restg Item Colour";
        BETFNItemRestgFromLoc_LT: Record "BET FN Item Restg From Loc";
        BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
        BETFNItemRestgOutboundQty_LT: Record "BET FN Item Restg Outbound Qty";
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
    begin
        BETFNItemRestgItemColour_LT.Reset();
        BETFNItemRestgItemColour_LT.SetRange("Document No.", "No.");
        if not BETFNItemRestgItemColour_LT.IsEmpty then
            BETFNItemRestgItemColour_LT.DeleteAll();

        BETFNItemRestgFromLoc_LT.Reset();
        BETFNItemRestgFromLoc_LT.SetRange("Document No.", "No.");
        if not BETFNItemRestgFromLoc_LT.IsEmpty then
            BETFNItemRestgFromLoc_LT.DeleteAll();

        BETFNItemRestgToLoc_LT.Reset();
        BETFNItemRestgToLoc_LT.SetRange("Document No.", "No.");
        if not BETFNItemRestgToLoc_LT.IsEmpty then
            BETFNItemRestgToLoc_LT.DeleteAll();

        BETFNItemRestgOutboundQty_LT.Reset();
        BETFNItemRestgOutboundQty_LT.SetRange("Document No.", "No.");
        if not BETFNItemRestgOutboundQty_LT.IsEmpty then
            BETFNItemRestgOutboundQty_LT.DeleteAll();

        BETFNItemRestgInboundQty_LT.Reset();
        BETFNItemRestgInboundQty_LT.SetRange("Document No.", "No.");
        if not BETFNItemRestgInboundQty_LT.IsEmpty then
            BETFNItemRestgInboundQty_LT.DeleteAll();

        BETFNItemRestgColourToLoc_LT.Reset();
        BETFNItemRestgColourToLoc_LT.SetRange("Document No.", "No.");
        if not BETFNItemRestgColourToLoc_LT.IsEmpty then
            BETFNItemRestgColourToLoc_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        BETFNFashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        BETFNFashionSetup_LT.Get();
        if "No." = '' then begin
            BETFNFashionSetup_LT.TestField("Restacking Nos.");
            NoSeriesManagement_LC.InitSeries(BETFNFashionSetup_LT."Restacking Nos.", xRec."No. Series", (WorkDate()), "No.", "No. Series");
        end;

        if "Starting Date Sales Rate" = 0D then
            "Starting Date Sales Rate" := CalcDate('<-1M>', WorkDate());
        if "Ending Date Sales Rate" = 0D then
            "Ending Date Sales Rate" := WorkDate();

        "Created Date" := WorkDate();
        "Created Time" := Time;
        "Created by user" := UserId;
    end;

    [Scope('OnPrem')]
    procedure AssistEdit(OldBETFNItemRestgHeader_PT: Record "BET FN Item Restg Header"): Boolean
    var
        BETFNItemRestgHeader_LT: Record "BET FN Item Restg Header";
        BETFNFashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        BETFNItemRestgHeader_LT := Rec;
        BETFNFashionSetup_LT.Get();
        BETFNFashionSetup_LT.TestField("Restacking Nos.");
        if NoSeriesManagement_LC.SelectSeries(BETFNFashionSetup_LT."Restacking Nos.", OldBETFNItemRestgHeader_PT."No. Series", BETFNItemRestgHeader_LT."No. Series") then begin
            NoSeriesManagement_LC.SetSeries(BETFNItemRestgHeader_LT."No.");
            Rec := BETFNItemRestgHeader_LT;
            exit(true);
        end;
    end;
}

