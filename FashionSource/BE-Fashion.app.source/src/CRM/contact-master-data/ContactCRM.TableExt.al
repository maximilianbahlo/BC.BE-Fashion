namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Contact;

tableextension 5079262 "Contact CRM" extends Contact
{
    AllowInCustomizations = AsReadWrite;

    fields
    {
        field(5594063; "BET FN Gender"; Enum "Gender")
        {
            Caption = 'Gender';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the gender of the contact.';
            trigger OnValidate()
            begin
                ProposeSalutationCode();
            end;
        }
        field(5594064; "BET FN Birthday"; Date)
        {
            Caption = 'Birthday';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the birthday of the contact.';

            trigger OnValidate()
            begin
                if "BET FN Birthday" = 0D then begin
                    "BET FN Birthday Month" := 0;
                    "BET FN Birthday Day" := 0;
                    "BET FN Birthday Year" := 0;
                    exit;
                end;

                "BET FN Birthday Month" := Date2DMY("BET FN Birthday", 2);
                "BET FN Birthday Day" := Date2DMY("BET FN Birthday", 1);
                "BET FN Birthday Year" := Date2DMY("BET FN Birthday", 3);
            end;
        }
        field(5594065; "BET FN Birthday Month"; Integer)
        {
            Caption = 'Birthday (Month)';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the month of the contact''s birthday.';

            trigger OnValidate()
            begin
                UpdateBirthdayFromParts();
            end;
        }
        field(5594066; "BET FN Birthday Day"; Integer)
        {
            Caption = 'Birthday (Day)';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the day of the contact''s birthday.';

            trigger OnValidate()
            begin
                UpdateBirthdayFromParts();
            end;
        }
        field(5594067; "BET FN Birthday Year"; Integer)
        {
            Caption = 'Birthday (Year)';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the year of the contact''s birthday.';

            trigger OnValidate()
            begin
                UpdateBirthdayFromParts();
            end;
        }
        field(5594068; "BET FN Block Postal Marketing"; Boolean)
        {
            Caption = 'Block Postal Marketing';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether postal marketing is blocked for the contact.';
        }
        field(5594069; "BET FN Block Newsletter Email"; Boolean)
        {
            Caption = 'Block Newsletter Email';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether newsletter emails are blocked for the contact.';
        }
        field(5594080; "BET FN Consent Newsletter Mail"; Boolean)
        {
            Caption = 'Consent Newsletter Mail';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the contact consented to newsletter emails.';

            trigger OnValidate()
            begin
                if "BET FN Consent Newsletter Mail" then
                    "BET FN Consent Date News Mail" := Today()
                else
                    "BET FN Consent Date News Mail" := 0D;
            end;
        }
        field(5594071; "BET FN Consent Date News Mail"; Date)
        {
            Caption = 'Newsletter Mail Consent Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which the contact consented to newsletter emails.';
        }
        field(5594072; "BET FN Consent Newsletter Post"; Boolean)
        {
            Caption = 'Consent Newsletter Post';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the contact consented to postal newsletters.';

            trigger OnValidate()
            begin
                if "BET FN Consent Newsletter Post" then
                    "BET FN Consent Date News Post" := Today()
                else
                    "BET FN Consent Date News Post" := 0D;
            end;
        }
        field(5594073; "BET FN Consent Date News Post"; Date)
        {
            Caption = 'Newsletter Post Consent Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which the contact consented to postal newsletters.';
        }
        field(5594074; "BET FN Consent Marketing Call"; Boolean)
        {
            Caption = 'Consent Marketing Call';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the contact consented to marketing calls.';

            trigger OnValidate()
            begin
                if "BET FN Consent Marketing Call" then
                    "BET FN Consent Date Mktg Call" := Today()
                else
                    "BET FN Consent Date Mktg Call" := 0D;
            end;
        }
        field(5594075; "BET FN Consent Date Mktg Call"; Date)
        {
            Caption = 'Marketing Call Consent Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which the contact consented to marketing calls.';
        }
        field(5594076; "BET FN Consent Social Network"; Boolean)
        {
            Caption = 'Consent Social Network';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the contact consented to social network marketing.';

            trigger OnValidate()
            begin
                if "BET FN Consent Social Network" then
                    "BET FN Consent Date Social" := Today()
                else
                    "BET FN Consent Date Social" := 0D;
            end;
        }
        field(5594077; "BET FN Consent Date Social"; Date)
        {
            Caption = 'Social Network Consent Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which the contact consented to social network marketing.';
        }
        field(5594085; "BET FN Academic Title"; Code[10])
        {
            Caption = 'Academic Title';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = "Title".Code where(Type = const("Academic Title"));
            ToolTip = 'Specifies the academic title of the contact.';

            trigger OnValidate()
            begin
                ProposeSalutationCode();
            end;
        }
        field(5594086; "BET FN Noble Title"; Code[10])
        {
            Caption = 'Noble Title';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = "Title".Code where(Type = const("Noble Title"));
            ToolTip = 'Specifies the noble title of the contact.';

            trigger OnValidate()
            begin
                ProposeSalutationCode();
            end;
        }
        //TODO: hidden because bonus objects are not yet included
        // field(5594087; "BET FN Bonus Points"; Decimal)
        // {
        //     Caption = 'Bonus Points';
        //     Editable = false;
        //     FieldClass = FlowField;
        //     CalcFormula = sum("BET FN Contact Bonus Entry".Points where("Contact No." = field("No."), Active = const(true)));
        //     ToolTip = 'Specifies the active bonus points of the contact.';
        // }
        // field(5594088; "BET FN Possible Voucher Value"; Decimal)
        // {
        //     Caption = 'Possible Voucher Value';
        //     Editable = false;
        //     FieldClass = FlowField;
        //     CalcFormula = sum("BET FN Contact Bonus Entry"."Voucher Value" where("Contact No." = field("No."), Redeemed = const(false), Active = const(true)));
        //     ToolTip = 'Specifies the possible voucher value of the contact.';
        // }
    }

    local procedure UpdateBirthdayFromParts()
    begin
        if ("BET FN Birthday Day" = 0) or ("BET FN Birthday Month" = 0) or ("BET FN Birthday Year" = 0) then begin
            "BET FN Birthday" := 0D;
            exit;
        end;

        "BET FN Birthday" := DMY2Date("BET FN Birthday Day", "BET FN Birthday Month", "BET FN Birthday Year");
    end;

    local procedure ProposeSalutationCode()
    var
        SalutationAssigned: Record "Salutation Assigned";
    begin
        if not FindSalutationAssigned(SalutationAssigned) then
            exit;

        Validate("Salutation Code", SalutationAssigned."Salutation Code");
    end;

    local procedure FindSalutationAssigned(var SalutationAssigned: Record "Salutation Assigned"): Boolean
    begin
        if ("BET FN Noble Title" <> '') and ("BET FN Academic Title" <> '') then
            if FindSalutationAssigned(SalutationAssigned, "BET FN Noble Title", "BET FN Academic Title") then
                exit(true);

        if "BET FN Noble Title" <> '' then
            if FindSalutationAssigned(SalutationAssigned, "BET FN Noble Title", '') then
                exit(true);

        if "BET FN Academic Title" <> '' then
            if FindSalutationAssigned(SalutationAssigned, '', "BET FN Academic Title") then
                exit(true);

        if FindSalutationAssigned(SalutationAssigned, '', '') then
            exit(true);

        exit(false);
    end;

    local procedure FindSalutationAssigned(var SalutationAssigned: Record "Salutation Assigned"; NobleTitle: Code[10]; AcademicTitle: Code[10]): Boolean
    begin
        exit(SalutationAssigned.Get(NobleTitle, AcademicTitle, "BET FN Gender"));
    end;

}