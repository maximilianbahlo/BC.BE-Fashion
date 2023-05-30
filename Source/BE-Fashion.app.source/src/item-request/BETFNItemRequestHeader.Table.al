/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
table 5079283 "BET FN Item Request Header"
{
    DataClassification = CustomerContent;
    Caption = 'Item Request Header';
    DrillDownPageId = "BET FN Item Requests";
    LookupPageId = "BET FN Item Requests";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            var
                BETFNItemRequestSetup: Record "BET FN Item Request Setup";
                NoSeriesMgt: Codeunit NoSeriesManagement;
            begin
                TestStatusOpen();

                if "No." <> xRec."No." then begin
                    BETFNItemRequestSetup.Get();
                    NoSeriesMgt.TestManual(BETFNItemRequestSetup."Item Request Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
                UpdateItemRequestLines(FieldCaption("Order Date"), false);
            end;
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
                UpdateItemRequestLines(FieldCaption("Location Code"), false);
            end;
        }
        field(5; "Salesperson Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(6; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(7; "Posting No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting No. Series';
            TableRelation = "No. Series";

            trigger OnValidate()
            var
                BETFNItemRequestSetup: Record "BET FN Item Request Setup";
                NoSeriesManagement: Codeunit NoSeriesManagement;
            begin
                TestStatusOpen();

                if "No." <> xRec."No." then begin
                    BETFNItemRequestSetup.Get();
                    NoSeriesManagement.TestManual(BETFNItemRequestSetup."Item Request Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(8; Status; Enum "BET FN Item Request Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(9; "Quantity Received"; Decimal)
        {
            Caption = 'Quantity Received';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("BET FN Item Request Line"."Quantity Received" Where("Document No." = field("No.")));
        }
        field(10; "Contact informed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Contact informed';
        }
        field(12; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
        }
        field(13; "First Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'First Name';

            trigger OnValidate()
            begin
                "Name" := StrSubstNo('%1 %2', "First Name", Surname);
            end;
        }
        field(14; "Middle Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Middle Name';

            trigger OnValidate()
            begin
                "Name" := StrSubstNo('%1 %2', "First Name", Surname);
            end;
        }
        field(15; Surname; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Surname';

            trigger OnValidate()
            begin
                "Name" := StrSubstNo('%1 %2', "First Name", Surname);
            end;
        }
        field(16; "Job Title"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Job Title';
        }
        field(17; "Is New Contact"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'New Contact';


            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
                TestField("Contact No.", '');
            end;
        }
        field(18; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            DataClassification = CustomerContent;
        }
        field(20; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            TableRelation = Contact;

            trigger OnValidate()
            var
                Contact: Record Contact;
            begin
                TestField(Status, Status::Open);

                if ("Contact No." <> '') then begin
                    Contact.Get("Contact No.");

                    "First Name" := Contact."First Name";
                    "Middle Name" := Contact."Middle Name";
                    Surname := Contact.Surname;
                    "Phone No." := Contact."Phone No.";
                    "E-Mail" := Contact."E-Mail";
                    "Name" := Contact.Name;
                    "Name 2" := Contact."Name 2";
                    Address := Contact.Address;
                    "Address 2" := Contact."Address 2";
                    "City" := Contact.City;
                    "Post Code" := Contact."Post Code";
                    "County" := Contact.County;
                    "Country/Region Code" := Contact."Country/Region Code";
                end else begin
                    Clear("First Name");
                    Clear("Middle Name");
                    Clear(Surname);
                    Clear("Name");
                    Clear("Name 2");
                    Clear(Address);
                    Clear("Address 2");
                    Clear("City");
                    Clear("Post Code");
                    Clear("County");
                    Clear("Country/Region Code");
                    Clear("Phone No.");
                    Clear("E-Mail");
                end;
            end;
        }
        field(24; "Name"; Text[100])
        {
            Caption = 'Name';
        }
        field(25; "Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Name 2';
        }
        field(26; Address; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Address';
        }
        field(27; "Address 2"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Address 2';
        }
        field(28; "City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'City';
            TableRelation = "Post Code".City;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                PostCode.ValidateCity(
                    "City", "Post Code", "County", "Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(29; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
            TableRelation = "Post Code";
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(
                    "City", "Post Code", "County", "Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(30; "County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'County';
        }
        field(31; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(40; "Phone No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(41; "E-Mail"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(50; "Line Amount (LCY)"; Decimal)
        {
            Caption = 'Line Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("BET FN Item Request Line"."Line Amount" where("Document No." = field("No.")));
        }
        field(60; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                TestStatusOpen();
                CalcFields("Item Description");

                if xRec."Item No." <> Rec."Item No." then begin
                    Size := '';
                    "Size Run" := '';
                    Colour := '';
                    "Variant Code" := '';
                end;
            end;
        }
        field(61; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = Lookup(Item.Description where("No." = field("Item No.")));
        }
        field(63; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour".Code;

            trigger OnValidate()
            begin
                TestStatusOpen();
                CalcFields("Colour Description");
            end;
        }
        field(64; "Colour Description"; Text[100])
        {
            Caption = 'Colour Description';
            FieldClass = FlowField;
            CalcFormula = Lookup("BET FN Colour".Description where(Code = field("Colour")));
        }
        field(65; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(66; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(67; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(70; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(71; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(72; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(204; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Doc. No. Occurrence';
        }
        field(300; "No. of Archived Versions"; Integer)
        {
            CalcFormula = Max("BET FN Item Request Head Arch"."Version No." WHERE("No." = FIELD("No."),
                                                                                "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'No. of Archived Versions';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.")
        {
        }
    }

    trigger OnDelete()
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNTransferOrderRejections: Record "BET FN Trans Order Rejection";
        TransferLine: Record "Transfer Line";
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        TransferLinesExistErr: Label 'You are not allowed to delete the item request because transfer lines existing for the item request %1.', Comment = '%1: Item request';
    begin
        // There must be no more transfer orders
        TransferLine.Reset();
        TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
        TransferLine.SetRange("BET FN Source No", Rec."No.");
        if not TransferLine.IsEmpty() then
            Error(TransferLinesExistErr, "No.");

        // Archive document
        BETFNItemRequestMgt.ArchiveItemRequest(Rec);

        // Delete Lines
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", "No.");
        if BETFNItemRequestLine.FindSet(true, false) then
            repeat
                BETFNItemRequestLine.Delete(true);
            until BETFNItemRequestLine.Next() = 0;

        // Delete Transfer Order Rejections
        BETFNTransferOrderRejections.Reset();
        BETFNTransferOrderRejections.SetRange("Source Document Type", BETFNTransferOrderRejections."Source Document Type"::"Item Request");
        BETFNTransferOrderRejections.SetRange("Source No.", "No.");
        BETFNItemRequestLine.LockTable();
        if not BETFNTransferOrderRejections.IsEmpty() then
            BETFNTransferOrderRejections.DeleteAll();
    end;

    trigger OnInsert()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            BETFNItemRequestSetup.Get();
            BETFNItemRequestSetup.TestField("Item Request Nos.");
            NoSeriesMgt.InitSeries(BETFNItemRequestSetup."Item Request Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
        InitRecord();
    end;

    var
        PostCode: Record "Post Code";

    procedure TestStatusOpen()
    begin
        TestField(Status, Rec.Status::Open);
    end;

    local procedure InitRecord()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        WhseEmployee: Record "Warehouse Employee";
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        Notification: Notification;
        NoDefaultLocationMsg: Label 'No default location defined for employee "%1". Please define one in "Warehouse Employee".', Comment = '%1: employee';
    begin
        BETFNItemRequestSetup.Get();
        "Order Date" := WorkDate();

        WhseEmployee.Reset();
        WhseEmployee.SetRange("User ID", UserID());
        WhseEmployee.SetRange(Default, true);

        if (WhseEmployee.Find('-')) and (WhseEmployee.Next() = 0) then
            Validate("Location Code", WhseEmployee."Location Code")
        else begin
            Notification.Message := StrSubstNo(NoDefaultLocationMsg, UserID());
            Notification.Scope := NotificationScope::LocalScope;
            Notification.Send();
        end;

        "Doc. No. Occurrence" := BETFNItemRequestMgt.GetNextOccurrenceNo("No.");
    end;

    procedure UpdateItemRequestLines(ChangedFieldName: Text[100]; AskQuestion: Boolean)
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", "No.");
        if not BETFNItemRequestLine.FindFirst() then
            exit;

        BETFNItemRequestLine.LockTable();
        BETFNItemRequestLine.Modify();

        BETFNItemRequestLine.Reset();

        BETFNItemRequestLine.SetRange("Document No.", "No.");
        if BETFNItemRequestLine.FindSet(true, false) then begin
            repeat

                case ChangedFieldName of
                    FieldCaption("Order Date"):
                        BETFNItemRequestLine.Validate("Order Date", "Order Date"); //Pricing
                    FieldCaption("Location Code"):
                        BETFNItemRequestLine.Validate("Location Code", "Location Code"); //Pricing
                end;
                BETFNItemRequestLine.Modify();
            until BETFNItemRequestLine.Next() = 0;
        end;
    end;

    procedure AssistEdit(OldItemRequest: Record "BET FN Item Request Header") Result: Boolean
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        Copy(Rec);
        BETFNItemRequestSetup.Get();
        if NoSeriesMgt.SelectSeries(BETFNItemRequestSetup."Item Request Nos.", OldItemRequest."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;

    procedure GetStatusStyleText() StatusStyleText: Text
    begin
        StatusStyleText := 'None';
        if Rec.Status = Rec.Status::Released then
            StatusStyleText := 'Strong';

        if Rec.Status = Rec.Status::Open then
            StatusStyleText := 'Attention';
    end;
}