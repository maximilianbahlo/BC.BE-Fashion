namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.Finance.Currency;
using Microsoft.Sales.Document;
using System.Security.AccessControl;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595069 DocumentCommissionLine
{
    Caption = 'Document Commission Line';
    DrillDownPageId = DocumentCommissionLines;
    LookupPageId = DocumentCommissionLines;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Permissions = tabledata "User" = r;

    fields
    {
        field(1; Type; Enum GeneralCommissionType)
        {
            Caption = 'Type';
        }
        field(2; "Source Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            NotBlank = true;
        }
        field(3; "Source Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Sales Header"."No." where("Document Type" = field("Source Document Type"));
        }
        field(4; "Source Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            NotBlank = true;
        }
        field(5; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            NotBlank = true;
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(7; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(10; "Main Agent"; Boolean)
        {
            Caption = 'Main Agent';
            Editable = false;
            ToolTip = 'Specifies the Main Agent.';
        }
        field(14; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Commission Code.';
            trigger OnValidate()
            var
                User: Record User;
            begin
                "Commission Rate" := 0;

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    User.SetLoadFields("User Name");
                    if not User.Get(UserSecurityId()) then
                        Error(UserNotFoundErr, User.TableCaption());
                    "Changed by" := User."User Name";
                end else
                    if "Original Commission Code" = "Commission Code" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission Code" = '' then
                            "Commission Rate" := "Original Commission Rate";
                    end;
            end;
        }
        field(15; "Commission Rate"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission.';
            AutoFormatType = 0;
            trigger OnValidate()
            var
                User: Record User;
            begin
                "Commission Code 20" := '';

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    User.SetLoadFields("User Name");
                    if User.Get(UserSecurityId()) then
                        "Changed by" := User."User Name";
                end else
                    if "Original Commission Rate" = "Commission Rate" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission Rate" = 0 then
                            "Commission Code 20" := "Original Commission Code 20";
                    end;
            end;
        }
        field(16; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(17; "Original Commission Rate"; Decimal)
        {
            Caption = 'Original Commission %';
            ToolTip = 'Specifies the Original Commission.';
            AutoFormatType = 0;
        }
        field(18; "Original Commission Code"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(20; "Commission From Posted Invoice"; Boolean)
        {
            Caption = 'Commission From Posted Invoice';
        }
        field(21; "Commission Code 20"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Commission Code.';
            trigger OnValidate()
            var
                User: Record User;
            begin
                "Commission Rate" := 0;

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    User.SetLoadFields("User Name");
                    if User.Get(UserSecurityId()) then
                        "Changed by" := User."User Name";
                end else
                    if "Original Commission Code 20" = "Commission Code 20" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission Code 20" = '' then
                            "Commission Rate" := "Original Commission Rate";
                    end;
            end;
        }
        field(22; "Original Commission Code 20"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(100; "Changed by"; Code[50])
        {
            Caption = 'Changed by';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the changing user.';
        }
        field(101; "Changing Date"; DateTime)
        {
            Caption = 'Changing Date';
            Editable = false;
            ToolTip = 'Specifies the Changing Date.';
        }
        field(102; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
            AutoFormatType = 0;
        }
        field(103; "Amount Including VAT"; Decimal)
        {
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
            Caption = 'Amount Including VAT';
            ToolTip = 'Specifies the Amount Including VAT.';
        }
        field(104; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the Discount Amount.';
            AutoFormatType = 0;
        }
        field(105; "Base Amount"; Decimal)
        {
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
            Caption = 'Base Amount';
            ToolTip = 'Specifies the Base Amount.';
        }
        field(106; "Commission Amount"; Decimal)
        {
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
            Caption = 'Commission Amount';
            ToolTip = 'Specifies the Commission Amount.';
        }
        field(107; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(108; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(109; "Calculated Commission Rate"; Decimal)
        {
            Caption = 'Calculated Commission %';
            ToolTip = 'Specifies the Calculated Commission.';
            AutoFormatType = 0;
        }
        field(110; Status; Enum DocCommissionLineStatus)
        {
            Caption = 'Status';
            Editable = false;
        }
        field(111; "Discount Amount Including VAT"; Decimal)
        {
            Caption = 'Discount Amount Including VAT';
            AutoFormatType = 0;
        }
        field(112; "Discount Rate"; Decimal)
        {
            Caption = 'Discount %';
            AutoFormatType = 0;
        }
        field(120; "Manually Created Line"; Boolean)
        {
            Caption = 'Manually Created Line';
            ToolTip = 'Specifies the if line is manually created.';
            trigger OnValidate()
            begin
                "Manually Created Line by" := HelpersGeneral.ReturnUserId();
                "Manually Created Line at" := WorkDate();
            end;
        }
        field(121; "Manually Created Line by"; Code[50])
        {
            Caption = 'Manually Created Line by';
            ToolTip = 'Specifies the creation user.';
        }
        field(122; "Manually Created Line at"; Date)
        {
            Caption = 'Manually Created Line at';
            ToolTip = 'Specifies the creation date.';
        }
    }

    keys
    {
        key(Key1; Type, "Source Document Type", "Source Document No.", "Source Document Line No.", "Agent No.")
        {
        }
        key(Key2; "Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type")
        {
            Clustered = true;
        }
        key(Key3; Type, "Source Document Type", "Source Document No.", "Source Document Line No.", "Manual Commission", "Manually Created Line")
        {

        }
    }

    fieldgroups
    {
    }
    var
        HelpersGeneral: Codeunit "BET FN Helpers General";
        UserNotFoundErr: Label '%1 not found', Comment = '%1 is the table caption of the User table.';
}

