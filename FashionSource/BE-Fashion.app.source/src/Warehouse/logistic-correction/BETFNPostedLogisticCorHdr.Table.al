/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407655 "BET FN Posted Logistic Cor Hdr"
{
    Caption = 'Posted Logistic Correction Header';
    DrillDownPageId = "BET FN Posted Logistic Cors";
    LookupPageId = "BET FN Posted Logistic Cors";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Posted Logistic Cor Ln" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("BET FN Active" = const(true));
            ToolTip = 'Specifies the Location Code.';
        }
        field(5; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(6; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";
            ToolTip = 'Specifies the Entry Type.';
        }
        field(7; "Document Date"; Date)
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(8; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(9; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(10; "Created by User"; Code[50])
        {
            Caption = 'Errichtet von';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating User.';
        }
        field(11; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code.';
        }
        field(12; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group.';
        }
        field(13; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(14; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
        }
        field(15; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
        }
        field(50; "Qty. Positive Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Posted Logistic Cor Ln".Quantity where("Document No." = field("No."),
                                                                            "Entry Type" = const("Positive Adjmt.")));
            Caption = 'Qty. Positive Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the positive adjustment quantity.';
        }
        field(51; "Qty. Negative Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Posted Logistic Cor Ln".Quantity where("Document No." = field("No."),
                                                                            "Entry Type" = const("Negative Adjmt.")));
            Caption = 'Qty. Negative Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the negative adjustment quantity .';
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(900; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            ToolTip = 'Specifies the Source Document No.';
        }
        field(901; "Source No. Series"; Code[20])
        {
            Caption = 'Source No. Series';
            Editable = false;
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Source No. Series.';
        }
        field(902; "Posted Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Posted Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(903; "Posted Time"; Time)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Posted Time';
            ToolTip = 'Specifies the Posting Time.';
        }
        field(904; "Posted by User"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Posted by User';
            ToolTip = 'Specifies the posting user.';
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

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnDelete()
    var
        PostedLogCorrectionLine_LT: Record "BET FN Posted Logistic Cor Ln";
    begin
        PostedLogCorrectionLine_LT.Reset();
        PostedLogCorrectionLine_LT.SetRange("Document No.", "No.");
        PostedLogCorrectionLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    begin
#pragma warning disable AL0432
        "Posted Date" := WorkDate();
        "Posted Time" := Time();
        "Posted by User" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;

    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ShowDimensionSet("Dimension Set ID", CopyStr(StrSubstNo('%1 %2', TableCaption(), "No."), 1, 250));
    end;

    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Posting Date", "No.");
        NavigateForm.Run();
    end;
}

