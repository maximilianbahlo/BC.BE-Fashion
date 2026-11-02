/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079419 "BET FN Posted Advice Header"
{

    Caption = 'Posted Advice Header';
    DrillDownPageId = "BET FN Posted Advice List";
    LookupPageId = "BET FN Posted Advice List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Posted Advice Line" = d;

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
        }
        field(11; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No.';
        }
#pragma warning disable AS0086
        field(12; "Buy-from Vendor Name"; Text[100])
        {
            Caption = 'Buy-from Vendor Name';
            ToolTip = 'Specifies the Buy-from Vendor Name.';
            ObsoleteState = Removed;
            ObsoleteReason = '#38868 Removed - field will be replaced with field 27 "Buy-from Vendor Name 100"';
            ObsoleteTag = '26.2';
        }
#pragma warning restore AS0086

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
        }
        field(26; "Vendor Invoice No."; Code[35])
        {
            Caption = 'Vendor Invoice No.';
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
        }
        field(49; "First Order No."; Code[20])
        {
            Caption = 'First Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the First Order No.';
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
            ToolTip = 'Specifies if the advice is canceled.';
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
            ToolTip = 'Specifies if the process is finished.';
        }
        field(71; "Shipping No. Series"; Code[20])
        {
            Caption = 'Shipping No. Series';
            TableRelation = "No. Series";
        }
        field(72; "Quantity Received"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Posted Advice Line"."Quantity Received" where("Document No." = field("No.")));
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
        field(200; "Finished from User"; Code[50])
        {
            Caption = 'Finished from User';
            ToolTip = 'Specifies the finishing user.';
        }
        field(201; "Finished at Date"; Date)
        {
            Caption = 'Finished at Date';
            ToolTip = 'Specifies the finishing date.';
        }
        field(202; "Finished at Time"; Time)
        {
            Caption = 'Finished at Time';
            ToolTip = 'Specifies the finishing time.';
        }
        field(204; "Source Advice No."; Code[20])
        {
            Caption = 'Source Advice No.';
            ToolTip = 'Specifies the Source Advice No.';
        }
        field(205; "Missing Qty. in Adv.Finished"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Posted Advice Line"."Missing Qty. in Adv.Finished" where("Document No." = field("No.")));
            Caption = 'Missing Qty. in Advice Finished';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the missing quantity.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Advice No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
    begin
        PostedAdviceLine_LT.Reset();
        PostedAdviceLine_LT.SetRange("Document No.", "No.");
        PostedAdviceLine_LT.DeleteAll();
    end;
}

