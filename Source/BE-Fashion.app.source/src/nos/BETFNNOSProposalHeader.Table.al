/// <summary>
/// [nos]
/// Modules: 
/// </summary>
table 5079374 "BET FN NOS Proposal Header"
{
    Caption = 'NOS Proposal Header';
    DrillDownPageID = "BET FN NOS Proposal List";
    LookupPageID = "BET FN NOS Proposal List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT."NOS Proposal");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(3; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5; "Season Name"; Text[30])
        {

            CalcFormula = Lookup("BET FN Season".Description where(Code = field(Season)));
            Caption = 'Season Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group';
            TableRelation = "Customer Price Group";

            trigger OnValidate()
            var
                PriceGroupChangeNotAllowedErr: Label 'Changing the Price Group after entering the Item is not allowed.';
            begin
                if "Price Group" <> xRec."Price Group" then begin
                    PrListLine_GT.Reset();
                    PrListLine_GT.SetRange("Document No.", "No.");
                    if PrListLine_GT.Find('-') then
                        Error(PriceGroupChangeNotAllowedErr);
                end;
            end;
        }
        field(7; "No. Series"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
        }
        field(8; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';
        }
        field(50; "Nos. of Item/Colours"; Integer)
        {

            CalcFormula = count("BET FN NOS Proposal Line" where("Document No." = field("No."),
                                                           "Line Type" = const(Quantity)));
            Caption = 'Nos. of Item/Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Total Qantitiy"; Decimal)
        {

            CalcFormula = sum("BET FN NOS Proposal Line"."Total Quantity" where("Document No." = field("No."),
                                                                          "Line Type" = const(Quantity)));
            Caption = 'Total Qantitiy';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(56; "Unit Cost Amount"; Decimal)
        {

            CalcFormula = sum("BET FN NOS Proposal Line"."Unit Cost Amount" where("Document No." = field("No."),
                                                                            "Line Type" = const(Quantity)));
            Caption = 'Unit Cost Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(57; "Whole Sales Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN NOS Proposal Line"."Whole Sales Amount" WHERE("Document No." = FIELD("No."),
                                                                              "Line Type" = const(Quantity)));
            Caption = 'Whole Sales Amount';
            DecimalPlaces = 2 : 5;
            Description = 'EK des Händlers';
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
        }
        field(58; "Gross Sales Amount"; Decimal)
        {

            CalcFormula = sum("BET FN NOS Proposal Line"."Gross Sales Amount" where("Document No." = field("No."),
                                                                              "Line Type" = const(Quantity)));
            Caption = 'Gross Sales Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(301; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Confirmed';
            OptionMembers = Open,Confirmed;
        }
        field(302; "Processing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Processing Date';
            Editable = false;
        }
        field(303; "Processed by User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Processed by User ID';
            Editable = false;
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
    begin
        PrListLine_GT.SetRange("Document No.", "No.");
        PrListLine_GT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("NOS Proposal");
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT."NOS Proposal", xRec."No. Series", 0D, "No.", "No. Series");
        end;
        "Start Date" := WorkDate();
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can only delete the record and enter a new.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NOSHeader_GT: Record "BET FN NOS Proposal Header";
        PrListLine_GT: Record "BET FN NOS Proposal Line";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(OldDoc_PT: Record "BET FN NOS Proposal Header"): Boolean
    begin
        NOSHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("NOS Proposal");
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT."NOS Proposal", OldDoc_PT."No. Series",
           NOSHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("NOS Proposal");
            NoSeriesMgt_GC.SetSeries(NOSHeader_GT."No.");
            Rec := NOSHeader_GT;
            exit(true);
        end;

    end;
}

