/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
table 5079320 "BET FN Label Print Job Header"
{
    Caption = 'Label Print Job Header';
    DrillDownPageId = "BET FN Label Print Jobs";
    LookupPageId = "BET FN Label Print Jobs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Label Print Job Line" = rd,
                      tabledata "BET FN Label Print Job Trkg Ln" = rd,
                      tabledata "Customer" = r,
                      tabledata "Customer Price Group" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the number of the Label Print Job according to the specific number series.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup_LT."Label Print Job Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(3; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the type of source document that the label print job relates to.';
        }
        field(4; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the number of the source document that the label print job originates from.';
        }
        field(6; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
            ToolTip = 'Specifies the code of the label type used in the label print job.';
        }
        field(7; "Printer Name"; Text[250])
        {
            Caption = 'Printer Name';
            TableRelation = Printer;
            ToolTip = 'Specifies the printer that the user will be allowed to use or on which the labels will be printed.';
        }
        field(8; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Printed';
            OptionMembers = Open,Released,Printed;
            ToolTip = 'Specifies whether the document is open, has been released to the next stage of processing or has already been printed.';
        }
        field(9; "Document Date"; Date)
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the date when the related document was created.';
        }
        field(10; "Sales Type"; Option)
        {
            Caption = 'Sales Type';
            OptionCaption = 'Customer,Customer Price Group,All Customers,Campaign';
            OptionMembers = Customer,"Customer Price Group","All Customers",Campaign;
            ToolTip = 'Specifies the sales price type, which defines whether the price is for an individual, group, all customers, or a campaign.';
            trigger OnValidate()
            begin
                if "Sales Type" <> xRec."Sales Type" then
                    "Sales Code" := '';
            end;
        }
        field(11; "Sales Code"; Code[20])
        {
            Caption = 'Sales Code';
            TableRelation = if ("Sales Type" = const("Customer Price Group")) "Customer Price Group"
            else
            if ("Sales Type" = const(Customer)) Customer
            else
            if ("Sales Type" = const(Campaign)) Campaign;
            ToolTip = 'Specifies the code that belongs to the Sales Type.';
            trigger OnValidate()
            var
                Customer_LT: Record Customer;
                CustomerPriceGroup_LT: Record "Customer Price Group";
                IsHandled_L: Boolean;
                CampaignPriceMsg: Label 'The FN Sales Price Calculation is currently not useable to find campaign prices.';
                SalesCodeBlankErr: Label '%1 must be blank.', Comment = '%1';
            begin
                if "Sales Code" <> '' then
                    case "Sales Type" of
                        "Sales Type"::"All Customers":
                            Error(SalesCodeBlankErr, FieldCaption("Sales Code"));
                        "Sales Type"::"Customer Price Group":
                            begin
                                CustomerPriceGroup_LT.Get(CopyStr("Sales Code", 1, MaxStrLen(CustomerPriceGroup_LT."Code")));
                                "Currency Code" := CustomerPriceGroup_LT."BET FN Currency Code";
                            end;
                        "Sales Type"::Customer:
                            begin
                                Customer_LT.Get("Sales Code");
                                "Currency Code" := Customer_LT."Currency Code";
                            end;
                        "Sales Type"::Campaign:
                            begin
                                IsHandled_L := false;
                                OnValidateSalesCodeForSalesTypeCampaign(Rec, IsHandled_L);
                                if not IsHandled_L then
                                    Message(CampaignPriceMsg);
                            end;
                    end;
            end;
        }
        field(12; "Sales Price Date"; Date)
        {
            Caption = 'Sales Price Date';
            ToolTip = 'Specifies the date from which the sales price should be found.';
        }
        field(13; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the code for the currency of the sales price.';
        }
        field(14; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the location of the source document or the location or the location where the label print job is used for.';
        }
        field(15; "Label Type Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Label Type".Description where(Code = field("Label Type")));
            Caption = 'Label Type Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the description of the label type used in the label print job.';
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
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
    begin
        LabelPrintJobTrackingLine_LT.Reset();
        LabelPrintJobTrackingLine_LT.SetRange("Document No.", "No.");
        LabelPrintJobTrackingLine_LT.DeleteAll();

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", "No.");
        LabelPrintJobLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Label Print Job Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Label Print Job Nos."));
            if NoSeries.AreRelated(FashionSetup_LT."Label Print Job Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT."Label Print Job Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Document Date" := WorkDate();
        "Sales Price Date" := WorkDate();
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    procedure AssistEdit(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; xLabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Label Print Job Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Label Print Job Nos."));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT."Label Print Job Nos.", xLabelPrintJobHeader_PT."No. Series", LabelPrintJobHeader_PT."No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateSalesCodeForSalesTypeCampaign(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var IsHandled_P: Boolean)
    begin
    end;
}

