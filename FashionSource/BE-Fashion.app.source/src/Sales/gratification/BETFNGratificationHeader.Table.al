/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079247 "BET FN Gratification Header"
{

    Caption = 'Gratification Header';
    DataCaptionFields = "No.", Description;
    DrillDownPageId = "BET FN Gratification List";
    LookupPageId = "BET FN Gratification List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Gratification Dtl Lns" = rd,
                      tabledata "BET FN Gratification Header" = r,
                      tabledata "BET FN Gratification Line" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT.Gratifications);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Creation Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Creation Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Evaluation Period"; Text[250])
        {
            Caption = 'Evaluation Period';
            Editable = false;
            ToolTip = 'Specifies the Evaluation Period.';
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(7; "No. Lines"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No.")));
            Caption = 'No. Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. Lines.';
        }
        field(8; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Gratification Dtl Lns"."Gratification Amount (LCY)" where("Document No." = field("No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
        }
        field(15; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released,Posted';
            OptionMembers = Open,Released,Posted;
            ToolTip = 'Specifies the Status.';
        }
        field(16; "No. with Gratification"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No."),
                                                            "Gratification Amount (LCY)" = filter(<> 0)));
            Caption = 'Nos. wit Gratification';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. with Gratification.';
        }
        field(17; "No. without Gratification"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No."),
                                                            "Gratification Amount (LCY)" = filter(= 0)));
            Caption = 'Nos. without Gratification';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. without Gratification.';
        }
        field(18; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(19; "Create Voucher"; Boolean)
        {
            Caption = 'Create Voucher';
            ToolTip = 'Specifies if Voucher is created.';
        }
        field(20; "Gratification Type"; Option)
        {
            Caption = 'Gratification Type';
            OptionCaption = 'Sales,Date';
            OptionMembers = Umsatz,Datum;
            ToolTip = 'Specifies the Gratification Type.';
        }
        field(23; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
        }
        field(24; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the Ending Date.';
        }
        field(25; "Created by"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created by';
            ToolTip = 'Specifies the Created by.';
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
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
    begin
        GratificationLine_GT.Reset();
        GratificationLine_GT.SetRange("Document No.", "No.");
        GratificationLine_GT.DeleteAll();

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", "No.");
        GratificationDetailLines_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Gratifications);
            if NoSeries.AreRelated(FashionSetup_GT.Gratifications, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT.Gratifications;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
#pragma warning disable AL0432
        "Creation Date" := WorkDate();
        "Created by" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        GratificationHeader_GT: Record "BET FN Gratification Header";
        GratificationLine_GT: Record "BET FN Gratification Line";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure AssistEdit(OldBonus_PT: Record "BET FN Gratification Header"): Boolean
    begin
        GratificationHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Gratifications);
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT.Gratifications, OldBonus_PT."No. Series",
           GratificationHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Gratifications);
            Rec := GratificationHeader_GT;
            Rec."No." := NoSeries.GetNextNo(GratificationHeader_GT."No. Series");
            exit(true);
        end;

    end;
}

