/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079418 "BET FN Advice Header"
{
    //                   - Neuer Schlüssel "Posted Whse. Receipt No." für Avisanlage

    Caption = 'Advice Header';
    DrillDownPageId = "BET FN Advice List";
    LookupPageId = "BET FN Advice List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Advice Line" = rmd,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "Vendor" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
            trigger OnValidate()
            begin
                CheckIfLinesExists();
            end;
        }
        field(6; "Vendor Shipment No."; Code[35])
        {
            Caption = 'Vendor Shipment No.';
            ToolTip = 'Specifies the Vendor Shipment No.';
        }
        field(9; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(10; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the Expected Receipt Date.';
            trigger OnValidate()
            var
                AdviceLine_LT: Record "BET FN Advice Line";
            begin
                AdviceLine_LT.Reset();
                AdviceLine_LT.SetRange("Document No.", "No.");
                AdviceLine_LT.ModifyAll("Expected Receipt Date", "Expected Receipt Date");
            end;
        }
        field(11; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No.';
            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
                CheckIfLinesExists();

                if "Buy-from Vendor No." <> '' then begin
                    Vendor_LT.Get("Buy-from Vendor No.");
                    "Buy-from Vend. Name" := Vendor_LT.Name;
                end else
                    "Buy-from Vend. Name" := '';
            end;
        }
        field(12; "Buy-from Vendor Name"; Text[100])
        {
            Caption = 'Buy-from Vendor Name';
            ToolTip = 'Specifies the Buy-from Vendor Name.';
            ObsoleteState = Removed;
            ObsoleteReason = '#38868 Removed - field will be replaced with field 27 "Buy-from Vend. Name" due to change in Pst. Advice Header.';
            ObsoleteTag = '26.2';
        }
        field(13; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Created,Received';
            OptionMembers = Created,Received;
        }
        field(14; "Target Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Target Location Code.';
            trigger OnValidate()
            var
                AdviceLine_LT: Record "BET FN Advice Line";
                AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                CannotBeLbl: Label 'cannot be %1', Comment = '%1';
            begin
                TestField("Transf. posted to targ. loc.", false);
                if ("Location Code" = "Target Location Code") and "Automatically created" then
                    FieldError("Target Location Code", StrSubstNo(CannotBeLbl, "Target Location Code"));
                Clear(AdviceMgt_LC);
                if "Target Location Code" <> xRec."Target Location Code" then
                    AdviceMgt_LC.DeleteWhseRequest(xRec);
                AdviceLine_LT.Reset();
                AdviceLine_LT.SetRange("Document No.", "No.");
                AdviceLine_LT.ModifyAll("Target Location Code", "Target Location Code");

                Clear(AdviceMgt_LC);
                AdviceMgt_LC.CreateWhseRequest(Rec, false);
            end;
        }
        field(15; "Automatically created"; Boolean)
        {
            Caption = 'Automatically created';
            ToolTip = 'Specifies if document is created automatically.';
        }
        field(16; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Purchaser Code.';
        }
        field(17; "Purchaser Name"; Text[100])
        {

            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Purchaser Code")));
            Caption = 'Purchaser Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Purchaser Name.';
        }
        field(24; "Transf. posted to targ. loc."; Boolean)
        {
            Caption = 'Transf. posted to targ. loc.';
            ToolTip = 'Specifies the Transf. posted to targ. loc.';
        }
        field(26; "Vendor Invoice No."; Code[35])
        {
            Caption = 'Vendor Invoice No.';
            ToolTip = 'Specifies the Vendor Invoice No.';
        }
        field(27; "Buy-from Vend. Name"; Text[100])
        {
            Caption = 'Buy-from Vendor Name';
            ToolTip = 'Specifies the Buy-from Vendor Name.';
        }
        field(35; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
            trigger OnValidate()
            begin
                CheckIfLinesExists();
            end;
        }
        field(48; Quantity; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Advice Line".Quantity where("Document No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(49; "First Order No."; Code[20])
        {
            Caption = 'First Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the First Order No.';
        }
        field(50; "Qty. Outstanding"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Advice Line"."Outstanding Quantity" where("Document No." = field("No.")));
            Caption = 'Qty. Outstanding';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the outstanding quantity.';
        }
        field(51; "Order Type (variable)"; Code[80])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(52; "Transport Reference"; Text[30])
        {
            Caption = 'Transport Reference';
            ToolTip = 'Specifies the Transport Reference.';
        }
        field(53; "Est. Time of Departure ETD"; Date)
        {
            Caption = 'Est. Time of Departure ETD';
            ToolTip = 'Specifies the "Est. Time of Departure ETD".';
        }
        field(54; "Port of Departure"; Code[10])
        {
            Caption = 'Port of Departure';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the Port of Departure.';
        }
        field(55; "Port of Arrival"; Code[10])
        {
            Caption = 'Port of Arrival';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the Port of Arrival.';
        }
        field(56; "Estimated Time of Arrival ETA"; Date)
        {
            Caption = 'Estimated Time of Arrival ETA';
            ToolTip = 'Specifies the "Estimated Time of Arrival ETA".';
        }
        field(57; "Bill of Lading No."; Code[20])
        {
            Caption = 'Bill of Lading No.';
            ToolTip = 'Specifies the Bill of Lading No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#50581 Replaced - field will be replaced with field 77 "Bill of Lading Number" (Code[50])';
            ObsoleteTag = '29.0';
        }
        field(58; "Container No."; Code[20])
        {
            Caption = 'Information Container No.';
            ToolTip = 'Specifies the Container No.';
        }
        field(59; "No. of Boxes"; Decimal)
        {
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the number of Boxes.';
        }
        field(60; "Type of shipment"; Enum "BET FN Whse Rcpt Type of Shpt.")
        {
            Caption = 'Type of Shipment';
            ToolTip = 'Specifies the Type of Shipment.';
        }
        field(61; "Unit Volume"; Decimal)
        {
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Unit Volume.';
        }
        field(62; Weight; Decimal)
        {
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Weight.';
        }
        field(63; "Customs Registration No."; Text[30])
        {
            Caption = 'Customs Registration No.';
            ToolTip = 'Specifies the Customs Registration No.';
        }
        field(64; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Editable = false;
        }
        field(65; "Posted Whs. Receipt No."; Code[20])
        {
            Caption = 'Posted Whs. Receipt No.';
            TableRelation = "Posted Whse. Receipt Header";
        }
        field(66; Canceled; Boolean)
        {
            Caption = 'Storniert';
            ToolTip = 'Specifies if Advice is canceled.';
        }
        field(67; "Cancel Date"; Date)
        {
            Caption = 'Stornodatum';
            ToolTip = 'Specifies the Cancel Date.';
        }
        field(68; "Canceled by"; Code[50])
        {
            Caption = 'Storniert von';
            ToolTip = 'Specifies the cancelling user.';
        }
        field(69; "Shipping No."; Code[20])
        {
            Caption = 'Shipping No.';
        }
        field(70; Finished; Boolean)
        {
            Caption = 'Finished';
        }
        field(71; "Shipping No. Series"; Code[20])
        {
            Caption = 'Shipping No. Series';
            TableRelation = "No. Series";
        }
        field(72; "Quantity Received"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Advice Line"."Quantity Received Total" where("Document No." = field("No.")));
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the received quantity.';
        }
        field(73; "Container Type"; Option)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
            ObsoleteTag = '27.4';
            Caption = 'Container Type';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
            ToolTip = 'Specifies the Container Type.';
        }
        field(74; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            TableRelation = "Transport Method";
            ToolTip = 'Specifies the Transport Method.';
        }
        field(75; "Transport Method Desc."; Text[100])
        {

            CalcFormula = lookup("Transport Method".Description where(Code = field("Transport Method")));
            Caption = 'Transport Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description of the Transport Method.';
        }
        field(76; "Container Type 2"; Code[20])
        {
            Caption = 'Container Type';
            TableRelation = "BET FN Container Type";
            ToolTip = 'Specifies the Container Type.';
        }
        field(77; "Bill of Lading Number"; Code[50])
        {
            Caption = 'Bill of Lading No.';
            ToolTip = 'Specifies the Bill of Lading No.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Vendor Shipment No.")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Posted Whs. Receipt No.")
        {
            MaintainSiftIndex = false;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Vendor Shipment No.", "Expected Receipt Date", "Target Location Code")
        {
        }
    }

    trigger OnDelete()
    var
        AdviceLine_LT: Record "BET FN Advice Line";
    begin
        if CurrFieldNo = 0 then
            TestField("Automatically created", false);


        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", "No.");
        AdviceLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Advices" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Advices"));
            if NoSeries.AreRelated(FashionSetup_LT.Advices, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT.Advices;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldQualityControlHeader_PT">Record "BET FN Advice Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldQualityControlHeader_PT: Record "BET FN Advice Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Advices" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Advices"));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT.Advices,
           OldQualityControlHeader_PT."No. Series", "No. Series")
        then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    /// <summary>
    /// CheckIfLinesExists.
    /// </summary>
    procedure CheckIfLinesExists()
    var
        AdviseLine_LT: Record "BET FN Advice Line";
        ChangeNotAllowedErr: Label 'Change not allowed becaus advise lines exists.';
    begin
        AdviseLine_LT.Reset();
        AdviseLine_LT.SetRange("Document No.", "No.");
        if not AdviseLine_LT.IsEmpty() then
            Error(ChangeNotAllowedErr);
    end;
}

